import SceneKit
import UIKit

/// Soft HT SoftBlazeMarkMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlazeMarkMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addVbmBlooms(on: root)
        addVbmStems(on: root)
        addVbmLeaves(on: root)
        addVbmBees(on: root)
        addVbmDew(on: root)
        addVbmGrass(on: root)
        addVbmButterfly(on: root)
        addVbmStone(on: root)
        addVbmSoil(on: root)
        addVbmCloth(on: root)
        addVbmBase(on: root)
        addVbmShadow(on: root)
        polishSoftBlazeMarkMossCrestMaterials(on: root)
    }

    private static func addVbmBlooms(on root: SCNNode) {
        if root.childNode(withName: "htVbmBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbmBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlazeMarkMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVbmStems(on root: SCNNode) {
        if root.childNode(withName: "htVbmStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbmStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlazeMarkMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVbmLeaves(on root: SCNNode) {
        if root.childNode(withName: "htVbmLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbmLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlazeMarkMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addVbmBees(on root: SCNNode) {
        if root.childNode(withName: "htVbmBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbmBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlazeMarkMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVbmDew(on root: SCNNode) {
        if root.childNode(withName: "htVbmDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbmDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlazeMarkMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addVbmGrass(on root: SCNNode) {
        if root.childNode(withName: "htVbmGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbmGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlazeMarkMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addVbmButterfly(on root: SCNNode) {
        if root.childNode(withName: "htVbmButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbmButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlazeMarkMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addVbmStone(on root: SCNNode) {
        if root.childNode(withName: "htVbmStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbmStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlazeMarkMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addVbmSoil(on root: SCNNode) {
        if root.childNode(withName: "htVbmSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbmSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlazeMarkMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVbmCloth(on root: SCNNode) {
        if root.childNode(withName: "htVbmCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbmCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlazeMarkMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVbmBase(on root: SCNNode) {
        if root.childNode(withName: "htVbmBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbmBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlazeMarkMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addVbmShadow(on root: SCNNode) {
        if root.childNode(withName: "htVbmShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htVbmShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softBlazeMarkMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlazeMarkMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
