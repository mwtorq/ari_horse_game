import SceneKit
import UIKit

/// Soft HT SoftTailCordRugMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTailCordRugMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHJBlooms(on: root)
        addFHJStems(on: root)
        addFHJLeaves(on: root)
        addFHJBees(on: root)
        addFHJDew(on: root)
        addFHJGrass(on: root)
        addFHJButterfly(on: root)
        addFHJStone(on: root)
        addFHJSoil(on: root)
        addFHJCloth(on: root)
        addFHJBase(on: root)
        addFHJShadow(on: root)
        polishSoftTailCordRugMossCrestMaterials(on: root)
    }

    private static func addFHJBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHJBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHJBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softTailCordRugMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHJStems(on root: SCNNode) {
        if root.childNode(withName: "htFHJStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHJStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softTailCordRugMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHJLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHJLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHJLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softTailCordRugMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHJBees(on root: SCNNode) {
        if root.childNode(withName: "htFHJBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHJBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softTailCordRugMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHJDew(on root: SCNNode) {
        if root.childNode(withName: "htFHJDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHJDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softTailCordRugMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHJGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHJGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHJGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softTailCordRugMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHJButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHJButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHJButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softTailCordRugMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHJStone(on root: SCNNode) {
        if root.childNode(withName: "htFHJStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHJStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softTailCordRugMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHJSoil(on root: SCNNode) {
        if root.childNode(withName: "htFHJSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHJSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTailCordRugMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHJCloth(on root: SCNNode) {
        if root.childNode(withName: "htFHJCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHJCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTailCordRugMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHJBase(on root: SCNNode) {
        if root.childNode(withName: "htFHJBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHJBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTailCordRugMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHJShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHJShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHJShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softTailCordRugMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTailCordRugMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
