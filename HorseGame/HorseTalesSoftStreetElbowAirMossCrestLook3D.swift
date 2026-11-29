import SceneKit
import UIKit

/// Soft HT SoftStreetElbowAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftStreetElbowAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENEBlooms(on: root)
        addENEStems(on: root)
        addENELeaves(on: root)
        addENEBees(on: root)
        addENEDew(on: root)
        addENEGrass(on: root)
        addENEButterfly(on: root)
        addENEStone(on: root)
        addENESoil(on: root)
        addENECloth(on: root)
        addENEBase(on: root)
        addENEShadow(on: root)
        polishSoftStreetElbowAirMossCrestMaterials(on: root)
    }

    private static func addENEBlooms(on root: SCNNode) {
        if root.childNode(withName: "htENEBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENEBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softStreetElbowAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENEStems(on root: SCNNode) {
        if root.childNode(withName: "htENEStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENEStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softStreetElbowAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENELeaves(on root: SCNNode) {
        if root.childNode(withName: "htENELeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENELeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softStreetElbowAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENEBees(on root: SCNNode) {
        if root.childNode(withName: "htENEBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENEBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softStreetElbowAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENEDew(on root: SCNNode) {
        if root.childNode(withName: "htENEDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENEDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softStreetElbowAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENEGrass(on root: SCNNode) {
        if root.childNode(withName: "htENEGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENEGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softStreetElbowAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENEButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENEButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENEButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softStreetElbowAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENEStone(on root: SCNNode) {
        if root.childNode(withName: "htENEStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENEStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softStreetElbowAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENESoil(on root: SCNNode) {
        if root.childNode(withName: "htENESoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENESoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStreetElbowAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENECloth(on root: SCNNode) {
        if root.childNode(withName: "htENECloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENECloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStreetElbowAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENEBase(on root: SCNNode) {
        if root.childNode(withName: "htENEBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENEBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStreetElbowAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENEShadow(on root: SCNNode) {
        if root.childNode(withName: "htENEShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENEShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softStreetElbowAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftStreetElbowAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
