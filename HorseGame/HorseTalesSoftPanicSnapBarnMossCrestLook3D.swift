import SceneKit
import UIKit

/// Soft HT SoftPanicSnapBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftPanicSnapBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFRFBlooms(on: root)
        addFRFStems(on: root)
        addFRFLeaves(on: root)
        addFRFBees(on: root)
        addFRFDew(on: root)
        addFRFGrass(on: root)
        addFRFButterfly(on: root)
        addFRFStone(on: root)
        addFRFSoil(on: root)
        addFRFCloth(on: root)
        addFRFBase(on: root)
        addFRFShadow(on: root)
        polishSoftPanicSnapBarnMossCrestMaterials(on: root)
    }

    private static func addFRFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFRFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRFBlooms"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let b = GeometryKit3D.softPanicSnapBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRFStems(on root: SCNNode) {
        if root.childNode(withName: "htFRFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRFStems"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<8 {
            let st = GeometryKit3D.softPanicSnapBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFRFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRFLeaves"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let l = GeometryKit3D.softPanicSnapBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFRFBees(on root: SCNNode) {
        if root.childNode(withName: "htFRFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRFBees"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let b = GeometryKit3D.softPanicSnapBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRFDew(on root: SCNNode) {
        if root.childNode(withName: "htFRFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRFDew"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<4 {
            let d = GeometryKit3D.softPanicSnapBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFRFGrass(on root: SCNNode) {
        if root.childNode(withName: "htFRFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRFGrass"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<5 {
            let g = GeometryKit3D.softPanicSnapBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFRFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFRFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRFButterfly"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<2 {
            let b = GeometryKit3D.softPanicSnapBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFRFStone(on root: SCNNode) {
        if root.childNode(withName: "htFRFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRFStone"
        let p = WorldCoords3D.place(.beach)
        for i in 0..<3 {
            let st = GeometryKit3D.softPanicSnapBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFRFSoil(on root: SCNNode) {
        if root.childNode(withName: "htFRFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRFSoil"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPanicSnapBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRFCloth(on root: SCNNode) {
        if root.childNode(withName: "htFRFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRFCloth"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPanicSnapBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRFBase(on root: SCNNode) {
        if root.childNode(withName: "htFRFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRFBase"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPanicSnapBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFRFShadow(on root: SCNNode) {
        if root.childNode(withName: "htFRFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFRFShadow"
        let p = WorldCoords3D.place(.beach)
        let n = GeometryKit3D.softPanicSnapBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftPanicSnapBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
