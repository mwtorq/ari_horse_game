import SceneKit
import UIKit

/// Soft HT SoftBuckleHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKOSBlooms(on: root)
        addKOSStems(on: root)
        addKOSLeaves(on: root)
        addKOSBees(on: root)
        addKOSDew(on: root)
        addKOSGrass(on: root)
        addKOSButterfly(on: root)
        addKOSStone(on: root)
        addKOSSoil(on: root)
        addKOSCloth(on: root)
        addKOSBase(on: root)
        addKOSShadow(on: root)
        polishSoftBuckleHookBarnMossCrestMaterials(on: root)
    }

    private static func addKOSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKOSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOSStems(on root: SCNNode) {
        if root.childNode(withName: "htKOSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKOSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKOSBees(on root: SCNNode) {
        if root.childNode(withName: "htKOSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOSDew(on root: SCNNode) {
        if root.childNode(withName: "htKOSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKOSGrass(on root: SCNNode) {
        if root.childNode(withName: "htKOSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKOSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKOSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKOSStone(on root: SCNNode) {
        if root.childNode(withName: "htKOSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKOSSoil(on root: SCNNode) {
        if root.childNode(withName: "htKOSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBuckleHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOSCloth(on root: SCNNode) {
        if root.childNode(withName: "htKOSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBuckleHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOSBase(on root: SCNNode) {
        if root.childNode(withName: "htKOSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBuckleHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKOSShadow(on root: SCNNode) {
        if root.childNode(withName: "htKOSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKOSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBuckleHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
