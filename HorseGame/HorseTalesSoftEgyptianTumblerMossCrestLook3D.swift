import SceneKit
import UIKit

/// Soft HT SoftEgyptianTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEgyptianTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBRJBlooms(on: root)
        addBRJStems(on: root)
        addBRJLeaves(on: root)
        addBRJBees(on: root)
        addBRJDew(on: root)
        addBRJGrass(on: root)
        addBRJButterfly(on: root)
        addBRJStone(on: root)
        addBRJSoil(on: root)
        addBRJCloth(on: root)
        addBRJBase(on: root)
        addBRJShadow(on: root)
        polishSoftEgyptianTumblerMossCrestMaterials(on: root)
    }

    private static func addBRJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBRJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRJBlooms"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let b = GeometryKit3D.softEgyptianTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRJStems(on root: SCNNode) {
        if root.childNode(withName: "htBRJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRJStems"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<8 {
            let st = GeometryKit3D.softEgyptianTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRJLeaves"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let l = GeometryKit3D.softEgyptianTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBRJBees(on root: SCNNode) {
        if root.childNode(withName: "htBRJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRJBees"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let b = GeometryKit3D.softEgyptianTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRJDew(on root: SCNNode) {
        if root.childNode(withName: "htBRJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRJDew"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<4 {
            let d = GeometryKit3D.softEgyptianTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBRJGrass(on root: SCNNode) {
        if root.childNode(withName: "htBRJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRJGrass"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<5 {
            let g = GeometryKit3D.softEgyptianTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBRJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBRJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRJButterfly"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<2 {
            let b = GeometryKit3D.softEgyptianTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRJStone(on root: SCNNode) {
        if root.childNode(withName: "htBRJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRJStone"
        let p = WorldCoords3D.place(.orchard)
        for i in 0..<3 {
            let st = GeometryKit3D.softEgyptianTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRJSoil(on root: SCNNode) {
        if root.childNode(withName: "htBRJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRJSoil"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEgyptianTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRJCloth(on root: SCNNode) {
        if root.childNode(withName: "htBRJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRJCloth"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEgyptianTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRJBase(on root: SCNNode) {
        if root.childNode(withName: "htBRJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRJBase"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEgyptianTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRJShadow(on root: SCNNode) {
        if root.childNode(withName: "htBRJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRJShadow"
        let p = WorldCoords3D.place(.orchard)
        let n = GeometryKit3D.softEgyptianTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEgyptianTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
