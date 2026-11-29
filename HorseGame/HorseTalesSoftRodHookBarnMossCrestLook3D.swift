import SceneKit
import UIKit

/// Soft HT SoftRodHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRodHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addKIOBlooms(on: root)
        addKIOStems(on: root)
        addKIOLeaves(on: root)
        addKIOBees(on: root)
        addKIODew(on: root)
        addKIOGrass(on: root)
        addKIOButterfly(on: root)
        addKIOStone(on: root)
        addKIOSoil(on: root)
        addKIOCloth(on: root)
        addKIOBase(on: root)
        addKIOShadow(on: root)
        polishSoftRodHookBarnMossCrestMaterials(on: root)
    }

    private static func addKIOBlooms(on root: SCNNode) {
        if root.childNode(withName: "htKIOBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIOBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softRodHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIOStems(on root: SCNNode) {
        if root.childNode(withName: "htKIOStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIOStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softRodHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIOLeaves(on root: SCNNode) {
        if root.childNode(withName: "htKIOLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIOLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softRodHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addKIOBees(on root: SCNNode) {
        if root.childNode(withName: "htKIOBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIOBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softRodHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIODew(on root: SCNNode) {
        if root.childNode(withName: "htKIODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIODew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softRodHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addKIOGrass(on root: SCNNode) {
        if root.childNode(withName: "htKIOGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIOGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softRodHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addKIOButterfly(on root: SCNNode) {
        if root.childNode(withName: "htKIOButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIOButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softRodHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addKIOStone(on root: SCNNode) {
        if root.childNode(withName: "htKIOStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIOStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softRodHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addKIOSoil(on root: SCNNode) {
        if root.childNode(withName: "htKIOSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIOSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRodHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIOCloth(on root: SCNNode) {
        if root.childNode(withName: "htKIOCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIOCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRodHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIOBase(on root: SCNNode) {
        if root.childNode(withName: "htKIOBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIOBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRodHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addKIOShadow(on root: SCNNode) {
        if root.childNode(withName: "htKIOShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htKIOShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softRodHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRodHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
