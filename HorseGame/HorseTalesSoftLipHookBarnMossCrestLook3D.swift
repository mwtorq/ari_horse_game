import SceneKit
import UIKit

/// Soft HT SoftLipHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftLipHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKLABlooms(on: root)
        addKLAStems(on: root)
        addKLALeaves(on: root)
        addKLABees(on: root)
        addKLADew(on: root)
        addKLAGrass(on: root)
        addKLAButterfly(on: root)
        addKLAStone(on: root)
        addKLASoil(on: root)
        addKLACloth(on: root)
        addKLABase(on: root)
        addKLAShadow(on: root)
        polishSoftLipHookBarnMossCrestMaterials(on: root)
    }

    private static func addKLABlooms(on root: SCNNode) {
        if root.childNode(withName: "htKLABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softLipHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLAStems(on root: SCNNode) {
        if root.childNode(withName: "htKLAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softLipHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLALeaves(on root: SCNNode) {
        if root.childNode(withName: "htKLALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softLipHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKLABees(on root: SCNNode) {
        if root.childNode(withName: "htKLABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softLipHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLADew(on root: SCNNode) {
        if root.childNode(withName: "htKLADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softLipHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKLAGrass(on root: SCNNode) {
        if root.childNode(withName: "htKLAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softLipHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKLAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKLAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softLipHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKLAStone(on root: SCNNode) {
        if root.childNode(withName: "htKLAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softLipHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKLASoil(on root: SCNNode) {
        if root.childNode(withName: "htKLASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLipHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLACloth(on root: SCNNode) {
        if root.childNode(withName: "htKLACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLipHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLABase(on root: SCNNode) {
        if root.childNode(withName: "htKLABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLipHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKLAShadow(on root: SCNNode) {
        if root.childNode(withName: "htKLAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKLAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softLipHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftLipHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
