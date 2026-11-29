import SceneKit
import UIKit

/// Soft HT SoftStrapHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStrapHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKNMBlooms(on: root)
        addKNMStems(on: root)
        addKNMLeaves(on: root)
        addKNMBees(on: root)
        addKNMDew(on: root)
        addKNMGrass(on: root)
        addKNMButterfly(on: root)
        addKNMStone(on: root)
        addKNMSoil(on: root)
        addKNMCloth(on: root)
        addKNMBase(on: root)
        addKNMShadow(on: root)
        polishSoftStrapHookBarnMossCrestMaterials(on: root)
    }

    private static func addKNMBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKNMBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNMBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStrapHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNMStems(on root: SCNNode) {
        if root.childNode(withName: "htKNMStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNMStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStrapHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNMLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKNMLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNMLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStrapHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKNMBees(on root: SCNNode) {
        if root.childNode(withName: "htKNMBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNMBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStrapHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNMDew(on root: SCNNode) {
        if root.childNode(withName: "htKNMDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNMDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStrapHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKNMGrass(on root: SCNNode) {
        if root.childNode(withName: "htKNMGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNMGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStrapHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKNMButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKNMButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNMButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStrapHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKNMStone(on root: SCNNode) {
        if root.childNode(withName: "htKNMStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNMStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStrapHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKNMSoil(on root: SCNNode) {
        if root.childNode(withName: "htKNMSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNMSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrapHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNMCloth(on root: SCNNode) {
        if root.childNode(withName: "htKNMCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNMCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrapHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNMBase(on root: SCNNode) {
        if root.childNode(withName: "htKNMBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNMBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrapHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKNMShadow(on root: SCNNode) {
        if root.childNode(withName: "htKNMShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKNMShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStrapHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStrapHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
