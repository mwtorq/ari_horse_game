import SceneKit
import UIKit

/// Soft HT SoftTubeFrameBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTubeFrameBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJSDBlooms(on: root)
        addJSDStems(on: root)
        addJSDLeaves(on: root)
        addJSDBees(on: root)
        addJSDDew(on: root)
        addJSDGrass(on: root)
        addJSDButterfly(on: root)
        addJSDStone(on: root)
        addJSDSoil(on: root)
        addJSDCloth(on: root)
        addJSDBase(on: root)
        addJSDShadow(on: root)
        polishSoftTubeFrameBarnMossCrestMaterials(on: root)
    }

    private static func addJSDBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJSDBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSDBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softTubeFrameBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSDStems(on root: SCNNode) {
        if root.childNode(withName: "htJSDStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSDStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softTubeFrameBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSDLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJSDLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSDLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softTubeFrameBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJSDBees(on root: SCNNode) {
        if root.childNode(withName: "htJSDBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSDBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softTubeFrameBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSDDew(on root: SCNNode) {
        if root.childNode(withName: "htJSDDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSDDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softTubeFrameBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJSDGrass(on root: SCNNode) {
        if root.childNode(withName: "htJSDGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSDGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softTubeFrameBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJSDButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJSDButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSDButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softTubeFrameBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJSDStone(on root: SCNNode) {
        if root.childNode(withName: "htJSDStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSDStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softTubeFrameBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJSDSoil(on root: SCNNode) {
        if root.childNode(withName: "htJSDSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSDSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTubeFrameBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSDCloth(on root: SCNNode) {
        if root.childNode(withName: "htJSDCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSDCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTubeFrameBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSDBase(on root: SCNNode) {
        if root.childNode(withName: "htJSDBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSDBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTubeFrameBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJSDShadow(on root: SCNNode) {
        if root.childNode(withName: "htJSDShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJSDShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softTubeFrameBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTubeFrameBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
