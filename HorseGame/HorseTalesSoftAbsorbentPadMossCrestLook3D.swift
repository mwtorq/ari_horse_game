import SceneKit
import UIKit

/// Soft HT SoftAbsorbentPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAbsorbentPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCIDBlooms(on: root)
        addCIDStems(on: root)
        addCIDLeaves(on: root)
        addCIDBees(on: root)
        addCIDDew(on: root)
        addCIDGrass(on: root)
        addCIDButterfly(on: root)
        addCIDStone(on: root)
        addCIDSoil(on: root)
        addCIDCloth(on: root)
        addCIDBase(on: root)
        addCIDShadow(on: root)
        polishSoftAbsorbentPadMossCrestMaterials(on: root)
    }

    private static func addCIDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCIDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIDBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softAbsorbentPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIDStems(on root: SCNNode) {
        if root.childNode(withName: "htCIDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIDStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softAbsorbentPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCIDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIDLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softAbsorbentPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCIDBees(on root: SCNNode) {
        if root.childNode(withName: "htCIDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIDBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softAbsorbentPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIDDew(on root: SCNNode) {
        if root.childNode(withName: "htCIDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIDDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softAbsorbentPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCIDGrass(on root: SCNNode) {
        if root.childNode(withName: "htCIDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIDGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softAbsorbentPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCIDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCIDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIDButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softAbsorbentPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCIDStone(on root: SCNNode) {
        if root.childNode(withName: "htCIDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIDStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softAbsorbentPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCIDSoil(on root: SCNNode) {
        if root.childNode(withName: "htCIDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIDSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAbsorbentPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIDCloth(on root: SCNNode) {
        if root.childNode(withName: "htCIDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIDCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAbsorbentPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIDBase(on root: SCNNode) {
        if root.childNode(withName: "htCIDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIDBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAbsorbentPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCIDShadow(on root: SCNNode) {
        if root.childNode(withName: "htCIDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCIDShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softAbsorbentPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAbsorbentPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
