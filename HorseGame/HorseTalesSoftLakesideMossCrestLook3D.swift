import SceneKit
import UIKit

/// Soft HT SoftLakesideMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLakesideMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addMpiBlooms(on: root)
        addMpiStems(on: root)
        addMpiLeaves(on: root)
        addMpiBees(on: root)
        addMpiDew(on: root)
        addMpiGrass(on: root)
        addMpiButterfly(on: root)
        addMpiStone(on: root)
        addMpiSoil(on: root)
        addMpiCloth(on: root)
        addMpiBase(on: root)
        addMpiShadow(on: root)
        polishSoftLakesideMossCrestMaterials(on: root)
    }

    private static func addMpiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htMpiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpiBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softLakesideMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMpiStems(on root: SCNNode) {
        if root.childNode(withName: "htMpiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpiStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softLakesideMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMpiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htMpiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpiLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softLakesideMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addMpiBees(on root: SCNNode) {
        if root.childNode(withName: "htMpiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpiBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softLakesideMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMpiDew(on root: SCNNode) {
        if root.childNode(withName: "htMpiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpiDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softLakesideMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addMpiGrass(on root: SCNNode) {
        if root.childNode(withName: "htMpiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpiGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softLakesideMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addMpiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htMpiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpiButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softLakesideMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addMpiStone(on root: SCNNode) {
        if root.childNode(withName: "htMpiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpiStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softLakesideMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addMpiSoil(on root: SCNNode) {
        if root.childNode(withName: "htMpiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpiSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLakesideMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMpiCloth(on root: SCNNode) {
        if root.childNode(withName: "htMpiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpiCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLakesideMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMpiBase(on root: SCNNode) {
        if root.childNode(withName: "htMpiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpiBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLakesideMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addMpiShadow(on root: SCNNode) {
        if root.childNode(withName: "htMpiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htMpiShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softLakesideMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLakesideMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
