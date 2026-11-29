import SceneKit
import UIKit

/// Soft HT SoftFleeceCoolerBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFleeceCoolerBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFGWBlooms(on: root)
        addFGWStems(on: root)
        addFGWLeaves(on: root)
        addFGWBees(on: root)
        addFGWDew(on: root)
        addFGWGrass(on: root)
        addFGWButterfly(on: root)
        addFGWStone(on: root)
        addFGWSoil(on: root)
        addFGWCloth(on: root)
        addFGWBase(on: root)
        addFGWShadow(on: root)
        polishSoftFleeceCoolerBarnMossCrestMaterials(on: root)
    }

    private static func addFGWBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFGWBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGWBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFleeceCoolerBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGWStems(on root: SCNNode) {
        if root.childNode(withName: "htFGWStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGWStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFleeceCoolerBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGWLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFGWLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGWLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFleeceCoolerBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFGWBees(on root: SCNNode) {
        if root.childNode(withName: "htFGWBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGWBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFleeceCoolerBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGWDew(on root: SCNNode) {
        if root.childNode(withName: "htFGWDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGWDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFleeceCoolerBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFGWGrass(on root: SCNNode) {
        if root.childNode(withName: "htFGWGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGWGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFleeceCoolerBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFGWButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFGWButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGWButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFleeceCoolerBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFGWStone(on root: SCNNode) {
        if root.childNode(withName: "htFGWStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGWStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFleeceCoolerBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFGWSoil(on root: SCNNode) {
        if root.childNode(withName: "htFGWSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGWSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFleeceCoolerBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGWCloth(on root: SCNNode) {
        if root.childNode(withName: "htFGWCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGWCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFleeceCoolerBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGWBase(on root: SCNNode) {
        if root.childNode(withName: "htFGWBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGWBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFleeceCoolerBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFGWShadow(on root: SCNNode) {
        if root.childNode(withName: "htFGWShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFGWShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softFleeceCoolerBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFleeceCoolerBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
