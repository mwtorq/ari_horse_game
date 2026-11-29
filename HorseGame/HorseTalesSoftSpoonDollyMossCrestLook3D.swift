import SceneKit
import UIKit

/// Soft HT SoftSpoonDollyMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpoonDollyMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addETRBlooms(on: root)
        addETRStems(on: root)
        addETRLeaves(on: root)
        addETRBees(on: root)
        addETRDew(on: root)
        addETRGrass(on: root)
        addETRButterfly(on: root)
        addETRStone(on: root)
        addETRSoil(on: root)
        addETRCloth(on: root)
        addETRBase(on: root)
        addETRShadow(on: root)
        polishSoftSpoonDollyMossCrestMaterials(on: root)
    }

    private static func addETRBlooms(on root: SCNNode) {
        if root.childNode(withName: "htETRBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETRBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpoonDollyMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETRStems(on root: SCNNode) {
        if root.childNode(withName: "htETRStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETRStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpoonDollyMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETRLeaves(on root: SCNNode) {
        if root.childNode(withName: "htETRLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETRLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpoonDollyMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addETRBees(on root: SCNNode) {
        if root.childNode(withName: "htETRBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETRBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpoonDollyMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETRDew(on root: SCNNode) {
        if root.childNode(withName: "htETRDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETRDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpoonDollyMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addETRGrass(on root: SCNNode) {
        if root.childNode(withName: "htETRGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETRGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpoonDollyMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addETRButterfly(on root: SCNNode) {
        if root.childNode(withName: "htETRButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETRButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpoonDollyMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addETRStone(on root: SCNNode) {
        if root.childNode(withName: "htETRStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETRStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpoonDollyMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addETRSoil(on root: SCNNode) {
        if root.childNode(withName: "htETRSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETRSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpoonDollyMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETRCloth(on root: SCNNode) {
        if root.childNode(withName: "htETRCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETRCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpoonDollyMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETRBase(on root: SCNNode) {
        if root.childNode(withName: "htETRBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETRBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpoonDollyMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addETRShadow(on root: SCNNode) {
        if root.childNode(withName: "htETRShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htETRShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softSpoonDollyMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpoonDollyMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
