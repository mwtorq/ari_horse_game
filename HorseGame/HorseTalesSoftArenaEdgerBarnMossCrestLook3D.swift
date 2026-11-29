import SceneKit
import UIKit

/// Soft HT SoftArenaEdgerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftArenaEdgerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFYZBlooms(on: root)
        addFYZStems(on: root)
        addFYZLeaves(on: root)
        addFYZBees(on: root)
        addFYZDew(on: root)
        addFYZGrass(on: root)
        addFYZButterfly(on: root)
        addFYZStone(on: root)
        addFYZSoil(on: root)
        addFYZCloth(on: root)
        addFYZBase(on: root)
        addFYZShadow(on: root)
        polishSoftArenaEdgerBarnMossCrestMaterials(on: root)
    }

    private static func addFYZBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFYZBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYZBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softArenaEdgerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYZStems(on root: SCNNode) {
        if root.childNode(withName: "htFYZStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYZStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softArenaEdgerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYZLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFYZLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYZLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softArenaEdgerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFYZBees(on root: SCNNode) {
        if root.childNode(withName: "htFYZBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYZBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softArenaEdgerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYZDew(on root: SCNNode) {
        if root.childNode(withName: "htFYZDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYZDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softArenaEdgerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFYZGrass(on root: SCNNode) {
        if root.childNode(withName: "htFYZGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYZGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softArenaEdgerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFYZButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFYZButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYZButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softArenaEdgerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFYZStone(on root: SCNNode) {
        if root.childNode(withName: "htFYZStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYZStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softArenaEdgerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFYZSoil(on root: SCNNode) {
        if root.childNode(withName: "htFYZSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYZSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softArenaEdgerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYZCloth(on root: SCNNode) {
        if root.childNode(withName: "htFYZCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYZCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softArenaEdgerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYZBase(on root: SCNNode) {
        if root.childNode(withName: "htFYZBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYZBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softArenaEdgerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFYZShadow(on root: SCNNode) {
        if root.childNode(withName: "htFYZShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFYZShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softArenaEdgerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftArenaEdgerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
