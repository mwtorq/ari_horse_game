import SceneKit
import UIKit

/// Soft HT SoftTurkishTumblerMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTurkishTumblerMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBRFBlooms(on: root)
        addBRFStems(on: root)
        addBRFLeaves(on: root)
        addBRFBees(on: root)
        addBRFDew(on: root)
        addBRFGrass(on: root)
        addBRFButterfly(on: root)
        addBRFStone(on: root)
        addBRFSoil(on: root)
        addBRFCloth(on: root)
        addBRFBase(on: root)
        addBRFShadow(on: root)
        polishSoftTurkishTumblerMossCrestMaterials(on: root)
    }

    private static func addBRFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBRFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTurkishTumblerMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRFStems(on root: SCNNode) {
        if root.childNode(withName: "htBRFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTurkishTumblerMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBRFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTurkishTumblerMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBRFBees(on root: SCNNode) {
        if root.childNode(withName: "htBRFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTurkishTumblerMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRFDew(on root: SCNNode) {
        if root.childNode(withName: "htBRFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTurkishTumblerMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBRFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBRFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTurkishTumblerMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBRFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBRFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTurkishTumblerMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBRFStone(on root: SCNNode) {
        if root.childNode(withName: "htBRFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTurkishTumblerMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBRFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBRFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTurkishTumblerMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBRFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTurkishTumblerMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRFBase(on root: SCNNode) {
        if root.childNode(withName: "htBRFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTurkishTumblerMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBRFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBRFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBRFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTurkishTumblerMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTurkishTumblerMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
