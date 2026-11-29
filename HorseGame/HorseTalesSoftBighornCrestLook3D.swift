import SceneKit
import UIKit

/// Soft HT SoftBighornCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBighornCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addOsiBlooms(on: root)
        addOsiStems(on: root)
        addOsiLeaves(on: root)
        addOsiBees(on: root)
        addOsiDew(on: root)
        addOsiGrass(on: root)
        addOsiButterfly(on: root)
        addOsiStone(on: root)
        addOsiSoil(on: root)
        addOsiCloth(on: root)
        addOsiBase(on: root)
        addOsiShadow(on: root)
        polishSoftBighornCrestMaterials(on: root)
    }

    private static func addOsiBlooms(on root: SCNNode) {
        if root.childNode(withName: "htOsiBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsiBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBighornCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOsiStems(on root: SCNNode) {
        if root.childNode(withName: "htOsiStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsiStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBighornCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOsiLeaves(on root: SCNNode) {
        if root.childNode(withName: "htOsiLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsiLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBighornCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addOsiBees(on root: SCNNode) {
        if root.childNode(withName: "htOsiBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsiBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBighornCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOsiDew(on root: SCNNode) {
        if root.childNode(withName: "htOsiDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsiDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBighornCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addOsiGrass(on root: SCNNode) {
        if root.childNode(withName: "htOsiGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsiGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBighornCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addOsiButterfly(on root: SCNNode) {
        if root.childNode(withName: "htOsiButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsiButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBighornCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addOsiStone(on root: SCNNode) {
        if root.childNode(withName: "htOsiStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsiStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBighornCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addOsiSoil(on root: SCNNode) {
        if root.childNode(withName: "htOsiSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsiSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBighornCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOsiCloth(on root: SCNNode) {
        if root.childNode(withName: "htOsiCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsiCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBighornCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOsiBase(on root: SCNNode) {
        if root.childNode(withName: "htOsiBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsiBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBighornCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addOsiShadow(on root: SCNNode) {
        if root.childNode(withName: "htOsiShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htOsiShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBighornCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBighornCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
