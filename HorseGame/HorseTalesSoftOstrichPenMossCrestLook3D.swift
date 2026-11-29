import SceneKit
import UIKit

/// Soft HT SoftOstrichPenMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftOstrichPenMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBOFBlooms(on: root)
        addBOFStems(on: root)
        addBOFLeaves(on: root)
        addBOFBees(on: root)
        addBOFDew(on: root)
        addBOFGrass(on: root)
        addBOFButterfly(on: root)
        addBOFStone(on: root)
        addBOFSoil(on: root)
        addBOFCloth(on: root)
        addBOFBase(on: root)
        addBOFShadow(on: root)
        polishSoftOstrichPenMossCrestMaterials(on: root)
    }

    private static func addBOFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBOFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOFBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softOstrichPenMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOFStems(on root: SCNNode) {
        if root.childNode(withName: "htBOFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOFStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softOstrichPenMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBOFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOFLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softOstrichPenMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBOFBees(on root: SCNNode) {
        if root.childNode(withName: "htBOFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOFBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softOstrichPenMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOFDew(on root: SCNNode) {
        if root.childNode(withName: "htBOFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOFDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softOstrichPenMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBOFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBOFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOFGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softOstrichPenMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBOFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBOFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOFButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softOstrichPenMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBOFStone(on root: SCNNode) {
        if root.childNode(withName: "htBOFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOFStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softOstrichPenMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBOFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBOFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOFSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOstrichPenMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBOFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOFCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOstrichPenMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOFBase(on root: SCNNode) {
        if root.childNode(withName: "htBOFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOFBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOstrichPenMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBOFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBOFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBOFShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softOstrichPenMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftOstrichPenMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
