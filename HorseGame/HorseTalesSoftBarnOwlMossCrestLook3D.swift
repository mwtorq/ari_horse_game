import SceneKit
import UIKit

/// Soft HT SoftBarnOwlMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBarnOwlMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBGFBlooms(on: root)
        addBGFStems(on: root)
        addBGFLeaves(on: root)
        addBGFBees(on: root)
        addBGFDew(on: root)
        addBGFGrass(on: root)
        addBGFButterfly(on: root)
        addBGFStone(on: root)
        addBGFSoil(on: root)
        addBGFCloth(on: root)
        addBGFBase(on: root)
        addBGFShadow(on: root)
        polishSoftBarnOwlMossCrestMaterials(on: root)
    }

    private static func addBGFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBGFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGFBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBarnOwlMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGFStems(on root: SCNNode) {
        if root.childNode(withName: "htBGFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGFStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBarnOwlMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBGFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGFLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBarnOwlMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBGFBees(on root: SCNNode) {
        if root.childNode(withName: "htBGFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGFBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBarnOwlMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGFDew(on root: SCNNode) {
        if root.childNode(withName: "htBGFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGFDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBarnOwlMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBGFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBGFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGFGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBarnOwlMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBGFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBGFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGFButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBarnOwlMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBGFStone(on root: SCNNode) {
        if root.childNode(withName: "htBGFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGFStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBarnOwlMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBGFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBGFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGFSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnOwlMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBGFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGFCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnOwlMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGFBase(on root: SCNNode) {
        if root.childNode(withName: "htBGFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGFBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnOwlMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBGFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBGFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBGFShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBarnOwlMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBarnOwlMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
