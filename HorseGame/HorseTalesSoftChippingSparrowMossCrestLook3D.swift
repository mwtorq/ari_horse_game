import SceneKit
import UIKit

/// Soft HT SoftChippingSparrowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChippingSparrowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBHSBlooms(on: root)
        addBHSStems(on: root)
        addBHSLeaves(on: root)
        addBHSBees(on: root)
        addBHSDew(on: root)
        addBHSGrass(on: root)
        addBHSButterfly(on: root)
        addBHSStone(on: root)
        addBHSSoil(on: root)
        addBHSCloth(on: root)
        addBHSBase(on: root)
        addBHSShadow(on: root)
        polishSoftChippingSparrowMossCrestMaterials(on: root)
    }

    private static func addBHSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBHSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHSBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softChippingSparrowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHSStems(on root: SCNNode) {
        if root.childNode(withName: "htBHSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHSStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softChippingSparrowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBHSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHSLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softChippingSparrowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBHSBees(on root: SCNNode) {
        if root.childNode(withName: "htBHSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHSBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softChippingSparrowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHSDew(on root: SCNNode) {
        if root.childNode(withName: "htBHSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHSDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softChippingSparrowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBHSGrass(on root: SCNNode) {
        if root.childNode(withName: "htBHSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHSGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softChippingSparrowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBHSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBHSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHSButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softChippingSparrowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBHSStone(on root: SCNNode) {
        if root.childNode(withName: "htBHSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHSStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softChippingSparrowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBHSSoil(on root: SCNNode) {
        if root.childNode(withName: "htBHSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHSSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChippingSparrowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHSCloth(on root: SCNNode) {
        if root.childNode(withName: "htBHSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHSCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChippingSparrowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHSBase(on root: SCNNode) {
        if root.childNode(withName: "htBHSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHSBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChippingSparrowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBHSShadow(on root: SCNNode) {
        if root.childNode(withName: "htBHSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBHSShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softChippingSparrowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChippingSparrowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
