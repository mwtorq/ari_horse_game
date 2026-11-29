import SceneKit
import UIKit

/// Soft HT SoftWashRackMatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWashRackMatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHFFBlooms(on: root)
        addHFFStems(on: root)
        addHFFLeaves(on: root)
        addHFFBees(on: root)
        addHFFDew(on: root)
        addHFFGrass(on: root)
        addHFFButterfly(on: root)
        addHFFStone(on: root)
        addHFFSoil(on: root)
        addHFFCloth(on: root)
        addHFFBase(on: root)
        addHFFShadow(on: root)
        polishSoftWashRackMatMossCrestMaterials(on: root)
    }

    private static func addHFFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHFFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFFBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softWashRackMatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFFStems(on root: SCNNode) {
        if root.childNode(withName: "htHFFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFFStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softWashRackMatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHFFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFFLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softWashRackMatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHFFBees(on root: SCNNode) {
        if root.childNode(withName: "htHFFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFFBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softWashRackMatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFFDew(on root: SCNNode) {
        if root.childNode(withName: "htHFFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFFDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softWashRackMatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHFFGrass(on root: SCNNode) {
        if root.childNode(withName: "htHFFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFFGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softWashRackMatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHFFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHFFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFFButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softWashRackMatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHFFStone(on root: SCNNode) {
        if root.childNode(withName: "htHFFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFFStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softWashRackMatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHFFSoil(on root: SCNNode) {
        if root.childNode(withName: "htHFFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFFSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWashRackMatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFFCloth(on root: SCNNode) {
        if root.childNode(withName: "htHFFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFFCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWashRackMatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFFBase(on root: SCNNode) {
        if root.childNode(withName: "htHFFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFFBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWashRackMatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHFFShadow(on root: SCNNode) {
        if root.childNode(withName: "htHFFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHFFShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softWashRackMatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWashRackMatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
