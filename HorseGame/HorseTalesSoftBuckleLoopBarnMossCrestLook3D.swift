import SceneKit
import UIKit

/// Soft HT SoftBuckleLoopBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBuckleLoopBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKPOBlooms(on: root)
        addKPOStems(on: root)
        addKPOLeaves(on: root)
        addKPOBees(on: root)
        addKPODew(on: root)
        addKPOGrass(on: root)
        addKPOButterfly(on: root)
        addKPOStone(on: root)
        addKPOSoil(on: root)
        addKPOCloth(on: root)
        addKPOBase(on: root)
        addKPOShadow(on: root)
        polishSoftBuckleLoopBarnMossCrestMaterials(on: root)
    }

    private static func addKPOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKPOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPOBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softBuckleLoopBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPOStems(on root: SCNNode) {
        if root.childNode(withName: "htKPOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPOStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softBuckleLoopBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKPOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPOLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softBuckleLoopBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKPOBees(on root: SCNNode) {
        if root.childNode(withName: "htKPOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPOBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softBuckleLoopBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPODew(on root: SCNNode) {
        if root.childNode(withName: "htKPODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softBuckleLoopBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKPOGrass(on root: SCNNode) {
        if root.childNode(withName: "htKPOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPOGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softBuckleLoopBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKPOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKPOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPOButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softBuckleLoopBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKPOStone(on root: SCNNode) {
        if root.childNode(withName: "htKPOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPOStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softBuckleLoopBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKPOSoil(on root: SCNNode) {
        if root.childNode(withName: "htKPOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPOSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBuckleLoopBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPOCloth(on root: SCNNode) {
        if root.childNode(withName: "htKPOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPOCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBuckleLoopBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPOBase(on root: SCNNode) {
        if root.childNode(withName: "htKPOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPOBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBuckleLoopBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKPOShadow(on root: SCNNode) {
        if root.childNode(withName: "htKPOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKPOShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softBuckleLoopBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBuckleLoopBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
