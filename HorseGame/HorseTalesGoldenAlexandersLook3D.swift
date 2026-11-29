import SceneKit
import UIKit

/// Soft HT GoldenAlexanders accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesGoldenAlexandersLook3D {

    static func applyAll(on root: SCNNode) {
        addGaxBlooms(on: root)
        addGaxStems(on: root)
        addGaxLeaves(on: root)
        addGaxBees(on: root)
        addGaxDew(on: root)
        addGaxGrass(on: root)
        addGaxButterfly(on: root)
        addGaxStone(on: root)
        addGaxSoil(on: root)
        addGaxCloth(on: root)
        addGaxBase(on: root)
        addGaxShadow(on: root)
        polishGoldenAlexandersMaterials(on: root)
    }

    private static func addGaxBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGaxBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaxBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.goldenAlexandersBloom(index: i)
            b.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.16, p.z + 0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGaxStems(on root: SCNNode) {
        if root.childNode(withName: "htGaxStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaxStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.goldenAlexandersStem(index: i)
            st.position = SCNVector3(p.x + 0.5 + Float(i % 4) * 0.12, 0.08, p.z + 0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGaxLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGaxLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaxLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.goldenAlexandersLeaf(index: i)
            l.position = SCNVector3(p.x + 0.45 + Float(i) * 0.12, 0.19, p.z + 0.3)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGaxBees(on root: SCNNode) {
        if root.childNode(withName: "htGaxBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaxBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.goldenAlexandersBee(index: i)
            b.position = SCNVector3(p.x + 0.6 + Float(i) * 0.12, 0.26, p.z + 0.45)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGaxDew(on root: SCNNode) {
        if root.childNode(withName: "htGaxDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaxDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.goldenAlexandersDew(index: i)
            d.position = SCNVector3(p.x + 0.55 + Float(i) * 0.08, 0.09, p.z + 0.4)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGaxGrass(on root: SCNNode) {
        if root.childNode(withName: "htGaxGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaxGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.goldenAlexandersGrass(index: i)
            g.position = SCNVector3(p.x + 0.4 + Float(i) * 0.1, 0.18, p.z + 0.25)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGaxButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGaxButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaxButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.goldenAlexandersButterfly(index: i)
            b.position = SCNVector3(p.x + 0.65 + Float(i) * 0.2, 0.32, p.z + 0.5)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGaxStone(on root: SCNNode) {
        if root.childNode(withName: "htGaxStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaxStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.goldenAlexandersStone(index: i)
            st.position = SCNVector3(p.x + 0.35 + Float(i) * 0.18, 0.05, p.z + 0.5)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGaxSoil(on root: SCNNode) {
        if root.childNode(withName: "htGaxSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaxSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.goldenAlexandersSoil()
        so.position = SCNVector3(p.x + 0.65, 0.03, p.z + 0.4)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addGaxCloth(on root: SCNNode) {
        if root.childNode(withName: "htGaxCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaxCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.goldenAlexandersCloth()
        c.position = SCNVector3(p.x + 0.65, 0.04, p.z + 0.4)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addGaxBase(on root: SCNNode) {
        if root.childNode(withName: "htGaxBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaxBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.goldenAlexandersBase()
        b.position = SCNVector3(p.x + 0.65, 0.01, p.z + 0.4)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addGaxShadow(on root: SCNNode) {
        if root.childNode(withName: "htGaxShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGaxShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.goldenAlexandersShadow()
        sh.position = SCNVector3(p.x + 0.65, 0.005, p.z + 0.4)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishGoldenAlexandersMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
