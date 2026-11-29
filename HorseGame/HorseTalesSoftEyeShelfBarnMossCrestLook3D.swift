import SceneKit
import UIKit

/// Soft HT SoftEyeShelfBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEyeShelfBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKFFBlooms(on: root)
        addKFFStems(on: root)
        addKFFLeaves(on: root)
        addKFFBees(on: root)
        addKFFDew(on: root)
        addKFFGrass(on: root)
        addKFFButterfly(on: root)
        addKFFStone(on: root)
        addKFFSoil(on: root)
        addKFFCloth(on: root)
        addKFFBase(on: root)
        addKFFShadow(on: root)
        polishSoftEyeShelfBarnMossCrestMaterials(on: root)
    }

    private static func addKFFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKFFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softEyeShelfBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFFStems(on root: SCNNode) {
        if root.childNode(withName: "htKFFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softEyeShelfBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKFFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softEyeShelfBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKFFBees(on root: SCNNode) {
        if root.childNode(withName: "htKFFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softEyeShelfBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFFDew(on root: SCNNode) {
        if root.childNode(withName: "htKFFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softEyeShelfBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKFFGrass(on root: SCNNode) {
        if root.childNode(withName: "htKFFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softEyeShelfBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKFFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKFFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softEyeShelfBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKFFStone(on root: SCNNode) {
        if root.childNode(withName: "htKFFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softEyeShelfBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKFFSoil(on root: SCNNode) {
        if root.childNode(withName: "htKFFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEyeShelfBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFFCloth(on root: SCNNode) {
        if root.childNode(withName: "htKFFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEyeShelfBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFFBase(on root: SCNNode) {
        if root.childNode(withName: "htKFFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEyeShelfBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKFFShadow(on root: SCNNode) {
        if root.childNode(withName: "htKFFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKFFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softEyeShelfBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEyeShelfBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
