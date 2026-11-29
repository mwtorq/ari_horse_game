import SceneKit
import UIKit

/// Soft HT SoftArenaWatererBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArenaWatererBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYXBlooms(on: root)
        addFYXStems(on: root)
        addFYXLeaves(on: root)
        addFYXBees(on: root)
        addFYXDew(on: root)
        addFYXGrass(on: root)
        addFYXButterfly(on: root)
        addFYXStone(on: root)
        addFYXSoil(on: root)
        addFYXCloth(on: root)
        addFYXBase(on: root)
        addFYXShadow(on: root)
        polishSoftArenaWatererBarnMossCrestMaterials(on: root)
    }

    private static func addFYXBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYXBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYXBlooms"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let b = GeometryKit3D.softArenaWatererBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYXStems(on root: SCNNode) {
        if root.childNode(withName: "htFYXStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYXStems"
        let p = WorldCoords3D.place(.house)
        for i in 0..<8 {
            let st = GeometryKit3D.softArenaWatererBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYXLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYXLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYXLeaves"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let l = GeometryKit3D.softArenaWatererBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYXBees(on root: SCNNode) {
        if root.childNode(withName: "htFYXBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYXBees"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let b = GeometryKit3D.softArenaWatererBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYXDew(on root: SCNNode) {
        if root.childNode(withName: "htFYXDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYXDew"
        let p = WorldCoords3D.place(.house)
        for i in 0..<4 {
            let d = GeometryKit3D.softArenaWatererBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYXGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYXGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYXGrass"
        let p = WorldCoords3D.place(.house)
        for i in 0..<5 {
            let g = GeometryKit3D.softArenaWatererBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYXButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYXButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYXButterfly"
        let p = WorldCoords3D.place(.house)
        for i in 0..<2 {
            let b = GeometryKit3D.softArenaWatererBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYXStone(on root: SCNNode) {
        if root.childNode(withName: "htFYXStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYXStone"
        let p = WorldCoords3D.place(.house)
        for i in 0..<3 {
            let st = GeometryKit3D.softArenaWatererBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYXSoil(on root: SCNNode) {
        if root.childNode(withName: "htFYXSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYXSoil"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softArenaWatererBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYXCloth(on root: SCNNode) {
        if root.childNode(withName: "htFYXCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYXCloth"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softArenaWatererBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYXBase(on root: SCNNode) {
        if root.childNode(withName: "htFYXBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYXBase"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softArenaWatererBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYXShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYXShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYXShadow"
        let p = WorldCoords3D.place(.house)
        let n = GeometryKit3D.softArenaWatererBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArenaWatererBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
