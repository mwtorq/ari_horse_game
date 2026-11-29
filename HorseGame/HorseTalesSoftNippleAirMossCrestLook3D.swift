import SceneKit
import UIKit

/// Soft HT SoftNippleAirMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNippleAirMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addENABlooms(on: root)
        addENAStems(on: root)
        addENALeaves(on: root)
        addENABees(on: root)
        addENADew(on: root)
        addENAGrass(on: root)
        addENAButterfly(on: root)
        addENAStone(on: root)
        addENASoil(on: root)
        addENACloth(on: root)
        addENABase(on: root)
        addENAShadow(on: root)
        polishSoftNippleAirMossCrestMaterials(on: root)
    }

    private static func addENABlooms(on root: SCNNode) {
        if root.childNode(withName: "htENABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softNippleAirMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENAStems(on root: SCNNode) {
        if root.childNode(withName: "htENAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softNippleAirMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENALeaves(on root: SCNNode) {
        if root.childNode(withName: "htENALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softNippleAirMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addENABees(on root: SCNNode) {
        if root.childNode(withName: "htENABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softNippleAirMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENADew(on root: SCNNode) {
        if root.childNode(withName: "htENADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softNippleAirMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addENAGrass(on root: SCNNode) {
        if root.childNode(withName: "htENAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softNippleAirMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addENAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htENAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softNippleAirMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addENAStone(on root: SCNNode) {
        if root.childNode(withName: "htENAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softNippleAirMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addENASoil(on root: SCNNode) {
        if root.childNode(withName: "htENASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNippleAirMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENACloth(on root: SCNNode) {
        if root.childNode(withName: "htENACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNippleAirMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENABase(on root: SCNNode) {
        if root.childNode(withName: "htENABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNippleAirMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addENAShadow(on root: SCNNode) {
        if root.childNode(withName: "htENAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htENAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNippleAirMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNippleAirMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
