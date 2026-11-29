import SceneKit
import UIKit

/// Soft HT SoftPlaquePegBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPlaquePegBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIYABlooms(on: root)
        addIYAStems(on: root)
        addIYALeaves(on: root)
        addIYABees(on: root)
        addIYADew(on: root)
        addIYAGrass(on: root)
        addIYAButterfly(on: root)
        addIYAStone(on: root)
        addIYASoil(on: root)
        addIYACloth(on: root)
        addIYABase(on: root)
        addIYAShadow(on: root)
        polishSoftPlaquePegBarnMossCrestMaterials(on: root)
    }

    private static func addIYABlooms(on root: SCNNode) {
        if root.childNode(withName: "htIYABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softPlaquePegBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYAStems(on root: SCNNode) {
        if root.childNode(withName: "htIYAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softPlaquePegBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYALeaves(on root: SCNNode) {
        if root.childNode(withName: "htIYALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softPlaquePegBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIYABees(on root: SCNNode) {
        if root.childNode(withName: "htIYABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softPlaquePegBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYADew(on root: SCNNode) {
        if root.childNode(withName: "htIYADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softPlaquePegBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIYAGrass(on root: SCNNode) {
        if root.childNode(withName: "htIYAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softPlaquePegBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIYAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIYAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softPlaquePegBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIYAStone(on root: SCNNode) {
        if root.childNode(withName: "htIYAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softPlaquePegBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIYASoil(on root: SCNNode) {
        if root.childNode(withName: "htIYASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPlaquePegBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYACloth(on root: SCNNode) {
        if root.childNode(withName: "htIYACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPlaquePegBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYABase(on root: SCNNode) {
        if root.childNode(withName: "htIYABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPlaquePegBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIYAShadow(on root: SCNNode) {
        if root.childNode(withName: "htIYAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIYAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softPlaquePegBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPlaquePegBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
