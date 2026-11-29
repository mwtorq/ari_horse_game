import SceneKit
import UIKit

/// Soft HT CulversSpike accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCulversSpikeLook3D {

    static func applyAll(on root: SCNNode) {
        addCvsBlooms(on: root)
        addCvsStems(on: root)
        addCvsLeaves(on: root)
        addCvsBees(on: root)
        addCvsDew(on: root)
        addCvsGrass(on: root)
        addCvsButterfly(on: root)
        addCvsStone(on: root)
        addCvsSoil(on: root)
        addCvsCloth(on: root)
        addCvsBase(on: root)
        addCvsShadow(on: root)
        polishCulversSpikeMaterials(on: root)
    }

    private static func addCvsBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCvsBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvsBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.culversSpikeBloom(index: i)
            b.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.3, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCvsStems(on root: SCNNode) {
        if root.childNode(withName: "htCvsStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvsStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.culversSpikeStem(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i % 4) * 0.12, 0.15, p.z + -0.35 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCvsLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCvsLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvsLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.culversSpikeLeaf(index: i)
            l.position = SCNVector3(p.x + -0.55 + Float(i) * 0.12, 0.33, p.z + -0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCvsBees(on root: SCNNode) {
        if root.childNode(withName: "htCvsBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvsBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.culversSpikeBee(index: i)
            b.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.4, p.z + -0.25)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCvsDew(on root: SCNNode) {
        if root.childNode(withName: "htCvsDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvsDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.culversSpikeDew(index: i)
            d.position = SCNVector3(p.x + -0.45 + Float(i) * 0.08, 0.16, p.z + -0.3)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCvsGrass(on root: SCNNode) {
        if root.childNode(withName: "htCvsGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvsGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.culversSpikeGrass(index: i)
            g.position = SCNVector3(p.x + -0.6 + Float(i) * 0.1, 0.32, p.z + -0.45)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCvsButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCvsButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvsButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.culversSpikeButterfly(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i) * 0.2, 0.46, p.z + -0.2)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCvsStone(on root: SCNNode) {
        if root.childNode(withName: "htCvsStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvsStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.culversSpikeStone(index: i)
            st.position = SCNVector3(p.x + -0.65 + Float(i) * 0.18, 0.05, p.z + -0.2)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCvsSoil(on root: SCNNode) {
        if root.childNode(withName: "htCvsSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvsSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let so = GeometryKit3D.culversSpikeSoil()
        so.position = SCNVector3(p.x + -0.35, 0.03, p.z + -0.3)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addCvsCloth(on root: SCNNode) {
        if root.childNode(withName: "htCvsCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvsCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let c = GeometryKit3D.culversSpikeCloth()
        c.position = SCNVector3(p.x + -0.35, 0.04, p.z + -0.3)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addCvsBase(on root: SCNNode) {
        if root.childNode(withName: "htCvsBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvsBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let b = GeometryKit3D.culversSpikeBase()
        b.position = SCNVector3(p.x + -0.35, 0.01, p.z + -0.3)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addCvsShadow(on root: SCNNode) {
        if root.childNode(withName: "htCvsShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCvsShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let sh = GeometryKit3D.culversSpikeShadow()
        sh.position = SCNVector3(p.x + -0.35, 0.005, p.z + -0.3)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishCulversSpikeMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
