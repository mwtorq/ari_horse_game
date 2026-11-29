import SceneKit
import UIKit

/// Soft HT SoftStableInterMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStableInterMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addGSDBlooms(on: root)
        addGSDStems(on: root)
        addGSDLeaves(on: root)
        addGSDBees(on: root)
        addGSDDew(on: root)
        addGSDGrass(on: root)
        addGSDButterfly(on: root)
        addGSDStone(on: root)
        addGSDSoil(on: root)
        addGSDCloth(on: root)
        addGSDBase(on: root)
        addGSDShadow(on: root)
        polishSoftStableInterMossCrestMaterials(on: root)
    }

    private static func addGSDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htGSDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSDBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softStableInterMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSDStems(on root: SCNNode) {
        if root.childNode(withName: "htGSDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSDStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softStableInterMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htGSDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSDLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softStableInterMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addGSDBees(on root: SCNNode) {
        if root.childNode(withName: "htGSDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSDBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softStableInterMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSDDew(on root: SCNNode) {
        if root.childNode(withName: "htGSDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSDDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softStableInterMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addGSDGrass(on root: SCNNode) {
        if root.childNode(withName: "htGSDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSDGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softStableInterMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addGSDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htGSDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSDButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softStableInterMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addGSDStone(on root: SCNNode) {
        if root.childNode(withName: "htGSDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSDStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softStableInterMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addGSDSoil(on root: SCNNode) {
        if root.childNode(withName: "htGSDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSDSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableInterMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSDCloth(on root: SCNNode) {
        if root.childNode(withName: "htGSDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSDCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableInterMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSDBase(on root: SCNNode) {
        if root.childNode(withName: "htGSDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSDBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableInterMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addGSDShadow(on root: SCNNode) {
        if root.childNode(withName: "htGSDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htGSDShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softStableInterMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStableInterMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
