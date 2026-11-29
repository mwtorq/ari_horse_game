import SceneKit
import UIKit

/// Soft HT SoftRosetteHookBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftRosetteHookBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIROBlooms(on: root)
        addIROStems(on: root)
        addIROLeaves(on: root)
        addIROBees(on: root)
        addIRODew(on: root)
        addIROGrass(on: root)
        addIROButterfly(on: root)
        addIROStone(on: root)
        addIROSoil(on: root)
        addIROCloth(on: root)
        addIROBase(on: root)
        addIROShadow(on: root)
        polishSoftRosetteHookBarnMossCrestMaterials(on: root)
    }

    private static func addIROBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIROBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIROBlooms"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let b = GeometryKit3D.softRosetteHookBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIROStems(on root: SCNNode) {
        if root.childNode(withName: "htIROStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIROStems"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<8 {
            let st = GeometryKit3D.softRosetteHookBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIROLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIROLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIROLeaves"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let l = GeometryKit3D.softRosetteHookBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIROBees(on root: SCNNode) {
        if root.childNode(withName: "htIROBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIROBees"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let b = GeometryKit3D.softRosetteHookBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIRODew(on root: SCNNode) {
        if root.childNode(withName: "htIRODew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIRODew"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<4 {
            let d = GeometryKit3D.softRosetteHookBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIROGrass(on root: SCNNode) {
        if root.childNode(withName: "htIROGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIROGrass"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<5 {
            let g = GeometryKit3D.softRosetteHookBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIROButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIROButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIROButterfly"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<2 {
            let b = GeometryKit3D.softRosetteHookBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIROStone(on root: SCNNode) {
        if root.childNode(withName: "htIROStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIROStone"
        let p = WorldCoords3D.place(.forest)
        for i in 0..<3 {
            let st = GeometryKit3D.softRosetteHookBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIROSoil(on root: SCNNode) {
        if root.childNode(withName: "htIROSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIROSoil"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRosetteHookBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIROCloth(on root: SCNNode) {
        if root.childNode(withName: "htIROCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIROCloth"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRosetteHookBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIROBase(on root: SCNNode) {
        if root.childNode(withName: "htIROBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIROBase"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRosetteHookBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIROShadow(on root: SCNNode) {
        if root.childNode(withName: "htIROShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIROShadow"
        let p = WorldCoords3D.place(.forest)
        let n = GeometryKit3D.softRosetteHookBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftRosetteHookBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
