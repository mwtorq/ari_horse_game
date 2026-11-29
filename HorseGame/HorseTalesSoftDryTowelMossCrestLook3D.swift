import SceneKit
import UIKit

/// Soft HT SoftDryTowelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftDryTowelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBCFBlooms(on: root)
        addBCFStems(on: root)
        addBCFLeaves(on: root)
        addBCFBees(on: root)
        addBCFDew(on: root)
        addBCFGrass(on: root)
        addBCFButterfly(on: root)
        addBCFStone(on: root)
        addBCFSoil(on: root)
        addBCFCloth(on: root)
        addBCFBase(on: root)
        addBCFShadow(on: root)
        polishSoftDryTowelMossCrestMaterials(on: root)
    }

    private static func addBCFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBCFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCFBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softDryTowelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCFStems(on root: SCNNode) {
        if root.childNode(withName: "htBCFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCFStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softDryTowelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBCFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCFLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softDryTowelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBCFBees(on root: SCNNode) {
        if root.childNode(withName: "htBCFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCFBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softDryTowelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCFDew(on root: SCNNode) {
        if root.childNode(withName: "htBCFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCFDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softDryTowelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBCFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBCFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCFGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softDryTowelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBCFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBCFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCFButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softDryTowelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBCFStone(on root: SCNNode) {
        if root.childNode(withName: "htBCFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCFStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softDryTowelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBCFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBCFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCFSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDryTowelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBCFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCFCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDryTowelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCFBase(on root: SCNNode) {
        if root.childNode(withName: "htBCFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCFBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDryTowelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBCFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBCFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBCFShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softDryTowelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftDryTowelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
