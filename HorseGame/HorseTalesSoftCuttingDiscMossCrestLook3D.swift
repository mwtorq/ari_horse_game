import SceneKit
import UIKit

/// Soft HT SoftCuttingDiscMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCuttingDiscMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addDJSBlooms(on: root)
        addDJSStems(on: root)
        addDJSLeaves(on: root)
        addDJSBees(on: root)
        addDJSDew(on: root)
        addDJSGrass(on: root)
        addDJSButterfly(on: root)
        addDJSStone(on: root)
        addDJSSoil(on: root)
        addDJSCloth(on: root)
        addDJSBase(on: root)
        addDJSShadow(on: root)
        polishSoftCuttingDiscMossCrestMaterials(on: root)
    }

    private static func addDJSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htDJSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softCuttingDiscMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJSStems(on root: SCNNode) {
        if root.childNode(withName: "htDJSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softCuttingDiscMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htDJSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softCuttingDiscMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addDJSBees(on root: SCNNode) {
        if root.childNode(withName: "htDJSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softCuttingDiscMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJSDew(on root: SCNNode) {
        if root.childNode(withName: "htDJSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softCuttingDiscMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addDJSGrass(on root: SCNNode) {
        if root.childNode(withName: "htDJSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softCuttingDiscMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addDJSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htDJSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softCuttingDiscMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addDJSStone(on root: SCNNode) {
        if root.childNode(withName: "htDJSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softCuttingDiscMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addDJSSoil(on root: SCNNode) {
        if root.childNode(withName: "htDJSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCuttingDiscMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJSCloth(on root: SCNNode) {
        if root.childNode(withName: "htDJSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCuttingDiscMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJSBase(on root: SCNNode) {
        if root.childNode(withName: "htDJSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCuttingDiscMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addDJSShadow(on root: SCNNode) {
        if root.childNode(withName: "htDJSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htDJSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softCuttingDiscMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCuttingDiscMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
