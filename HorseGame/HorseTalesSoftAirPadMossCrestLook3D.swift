import SceneKit
import UIKit

/// Soft HT SoftAirPadMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftAirPadMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBDFBlooms(on: root)
        addBDFStems(on: root)
        addBDFLeaves(on: root)
        addBDFBees(on: root)
        addBDFDew(on: root)
        addBDFGrass(on: root)
        addBDFButterfly(on: root)
        addBDFStone(on: root)
        addBDFSoil(on: root)
        addBDFCloth(on: root)
        addBDFBase(on: root)
        addBDFShadow(on: root)
        polishSoftAirPadMossCrestMaterials(on: root)
    }

    private static func addBDFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBDFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDFBlooms"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let b = GeometryKit3D.softAirPadMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDFStems(on root: SCNNode) {
        if root.childNode(withName: "htBDFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDFStems"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<8 {
            let st = GeometryKit3D.softAirPadMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBDFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDFLeaves"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let l = GeometryKit3D.softAirPadMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBDFBees(on root: SCNNode) {
        if root.childNode(withName: "htBDFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDFBees"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let b = GeometryKit3D.softAirPadMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDFDew(on root: SCNNode) {
        if root.childNode(withName: "htBDFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDFDew"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<4 {
            let d = GeometryKit3D.softAirPadMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBDFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBDFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDFGrass"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<5 {
            let g = GeometryKit3D.softAirPadMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBDFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBDFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDFButterfly"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<2 {
            let b = GeometryKit3D.softAirPadMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBDFStone(on root: SCNNode) {
        if root.childNode(withName: "htBDFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDFStone"
        let p = WorldCoords3D.place(.wildMeadow)
        for i in 0..<3 {
            let st = GeometryKit3D.softAirPadMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBDFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBDFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDFSoil"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAirPadMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBDFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDFCloth"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAirPadMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDFBase(on root: SCNNode) {
        if root.childNode(withName: "htBDFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDFBase"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAirPadMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBDFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBDFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBDFShadow"
        let p = WorldCoords3D.place(.wildMeadow)
        let n = GeometryKit3D.softAirPadMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftAirPadMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
