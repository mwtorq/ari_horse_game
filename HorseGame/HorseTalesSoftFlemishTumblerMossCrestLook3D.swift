import SceneKit
import UIKit

/// Soft HT SoftFlemishTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFlemishTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBRSBlooms(on: root)
        addBRSStems(on: root)
        addBRSLeaves(on: root)
        addBRSBees(on: root)
        addBRSDew(on: root)
        addBRSGrass(on: root)
        addBRSButterfly(on: root)
        addBRSStone(on: root)
        addBRSSoil(on: root)
        addBRSCloth(on: root)
        addBRSBase(on: root)
        addBRSShadow(on: root)
        polishSoftFlemishTumblerMossCrestMaterials(on: root)
    }

    private static func addBRSBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBRSBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRSBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softFlemishTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRSStems(on root: SCNNode) {
        if root.childNode(withName: "htBRSStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRSStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softFlemishTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRSLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRSLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRSLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softFlemishTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBRSBees(on root: SCNNode) {
        if root.childNode(withName: "htBRSBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRSBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softFlemishTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRSDew(on root: SCNNode) {
        if root.childNode(withName: "htBRSDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRSDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softFlemishTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBRSGrass(on root: SCNNode) {
        if root.childNode(withName: "htBRSGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRSGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softFlemishTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBRSButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBRSButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRSButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softFlemishTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRSStone(on root: SCNNode) {
        if root.childNode(withName: "htBRSStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRSStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softFlemishTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRSSoil(on root: SCNNode) {
        if root.childNode(withName: "htBRSSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRSSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlemishTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRSCloth(on root: SCNNode) {
        if root.childNode(withName: "htBRSCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRSCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlemishTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRSBase(on root: SCNNode) {
        if root.childNode(withName: "htBRSBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRSBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlemishTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRSShadow(on root: SCNNode) {
        if root.childNode(withName: "htBRSShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRSShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softFlemishTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFlemishTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
