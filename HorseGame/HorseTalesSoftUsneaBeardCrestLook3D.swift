import SceneKit
import UIKit

/// Soft HT SoftUsneaBeardCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftUsneaBeardCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addWsiBlooms(on: root)
        addWsiStems(on: root)
        addWsiLeaves(on: root)
        addWsiBees(on: root)
        addWsiDew(on: root)
        addWsiGrass(on: root)
        addWsiButterfly(on: root)
        addWsiStone(on: root)
        addWsiSoil(on: root)
        addWsiCloth(on: root)
        addWsiBase(on: root)
        addWsiShadow(on: root)
        polishSoftUsneaBeardCrestMaterials(on: root)
    }

    private static func addWsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htWsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsiBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softUsneaBeardCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWsiStems(on root: SCNNode) {
        if root.childNode(withName: "htWsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsiStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softUsneaBeardCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htWsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsiLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softUsneaBeardCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addWsiBees(on root: SCNNode) {
        if root.childNode(withName: "htWsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsiBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softUsneaBeardCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWsiDew(on root: SCNNode) {
        if root.childNode(withName: "htWsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsiDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softUsneaBeardCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addWsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htWsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsiGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softUsneaBeardCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addWsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htWsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsiButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softUsneaBeardCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addWsiStone(on root: SCNNode) {
        if root.childNode(withName: "htWsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsiStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softUsneaBeardCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addWsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htWsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsiSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUsneaBeardCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htWsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsiCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUsneaBeardCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWsiBase(on root: SCNNode) {
        if root.childNode(withName: "htWsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsiBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUsneaBeardCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addWsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htWsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htWsiShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softUsneaBeardCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftUsneaBeardCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
