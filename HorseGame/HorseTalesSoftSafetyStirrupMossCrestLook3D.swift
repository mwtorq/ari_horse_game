import SceneKit
import UIKit

/// Soft HT SoftSafetyStirrupMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSafetyStirrupMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFJSBlooms(on: root)
        addFJSStems(on: root)
        addFJSLeaves(on: root)
        addFJSBees(on: root)
        addFJSDew(on: root)
        addFJSGrass(on: root)
        addFJSButterfly(on: root)
        addFJSStone(on: root)
        addFJSSoil(on: root)
        addFJSCloth(on: root)
        addFJSBase(on: root)
        addFJSShadow(on: root)
        polishSoftSafetyStirrupMossCrestMaterials(on: root)
    }

    private static func addFJSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFJSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSafetyStirrupMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJSStems(on root: SCNNode) {
        if root.childNode(withName: "htFJSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSafetyStirrupMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFJSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSafetyStirrupMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFJSBees(on root: SCNNode) {
        if root.childNode(withName: "htFJSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSafetyStirrupMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJSDew(on root: SCNNode) {
        if root.childNode(withName: "htFJSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSafetyStirrupMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFJSGrass(on root: SCNNode) {
        if root.childNode(withName: "htFJSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSafetyStirrupMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFJSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFJSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSafetyStirrupMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFJSStone(on root: SCNNode) {
        if root.childNode(withName: "htFJSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSafetyStirrupMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFJSSoil(on root: SCNNode) {
        if root.childNode(withName: "htFJSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSafetyStirrupMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJSCloth(on root: SCNNode) {
        if root.childNode(withName: "htFJSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSafetyStirrupMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJSBase(on root: SCNNode) {
        if root.childNode(withName: "htFJSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSafetyStirrupMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFJSShadow(on root: SCNNode) {
        if root.childNode(withName: "htFJSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFJSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softSafetyStirrupMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSafetyStirrupMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
