import SceneKit
import UIKit

/// Soft HT SoftSpurNeckBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpurNeckBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addICJBlooms(on: root)
        addICJStems(on: root)
        addICJLeaves(on: root)
        addICJBees(on: root)
        addICJDew(on: root)
        addICJGrass(on: root)
        addICJButterfly(on: root)
        addICJStone(on: root)
        addICJSoil(on: root)
        addICJCloth(on: root)
        addICJBase(on: root)
        addICJShadow(on: root)
        polishSoftSpurNeckBarnMossCrestMaterials(on: root)
    }

    private static func addICJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htICJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpurNeckBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICJStems(on root: SCNNode) {
        if root.childNode(withName: "htICJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpurNeckBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htICJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpurNeckBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addICJBees(on root: SCNNode) {
        if root.childNode(withName: "htICJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpurNeckBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICJDew(on root: SCNNode) {
        if root.childNode(withName: "htICJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpurNeckBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addICJGrass(on root: SCNNode) {
        if root.childNode(withName: "htICJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpurNeckBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addICJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htICJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpurNeckBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addICJStone(on root: SCNNode) {
        if root.childNode(withName: "htICJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpurNeckBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addICJSoil(on root: SCNNode) {
        if root.childNode(withName: "htICJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpurNeckBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICJCloth(on root: SCNNode) {
        if root.childNode(withName: "htICJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpurNeckBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICJBase(on root: SCNNode) {
        if root.childNode(withName: "htICJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpurNeckBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addICJShadow(on root: SCNNode) {
        if root.childNode(withName: "htICJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htICJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softSpurNeckBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpurNeckBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
