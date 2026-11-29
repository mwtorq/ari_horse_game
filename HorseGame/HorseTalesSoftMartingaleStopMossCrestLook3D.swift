import SceneKit
import UIKit

/// Soft HT SoftMartingaleStopMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftMartingaleStopMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBBJBlooms(on: root)
        addBBJStems(on: root)
        addBBJLeaves(on: root)
        addBBJBees(on: root)
        addBBJDew(on: root)
        addBBJGrass(on: root)
        addBBJButterfly(on: root)
        addBBJStone(on: root)
        addBBJSoil(on: root)
        addBBJCloth(on: root)
        addBBJBase(on: root)
        addBBJShadow(on: root)
        polishSoftMartingaleStopMossCrestMaterials(on: root)
    }

    private static func addBBJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBBJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBJBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softMartingaleStopMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBJStems(on root: SCNNode) {
        if root.childNode(withName: "htBBJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBJStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softMartingaleStopMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBBJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBJLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softMartingaleStopMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBBJBees(on root: SCNNode) {
        if root.childNode(withName: "htBBJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBJBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softMartingaleStopMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBJDew(on root: SCNNode) {
        if root.childNode(withName: "htBBJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBJDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softMartingaleStopMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBBJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBBJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBJGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softMartingaleStopMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBBJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBBJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBJButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softMartingaleStopMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBBJStone(on root: SCNNode) {
        if root.childNode(withName: "htBBJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBJStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softMartingaleStopMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBBJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBBJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBJSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMartingaleStopMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBBJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBJCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMartingaleStopMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBJBase(on root: SCNNode) {
        if root.childNode(withName: "htBBJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBJBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMartingaleStopMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBBJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBBJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBBJShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softMartingaleStopMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftMartingaleStopMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
