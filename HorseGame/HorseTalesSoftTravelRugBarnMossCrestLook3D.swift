import SceneKit
import UIKit

/// Soft HT SoftTravelRugBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTravelRugBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFHVBlooms(on: root)
        addFHVStems(on: root)
        addFHVLeaves(on: root)
        addFHVBees(on: root)
        addFHVDew(on: root)
        addFHVGrass(on: root)
        addFHVButterfly(on: root)
        addFHVStone(on: root)
        addFHVSoil(on: root)
        addFHVCloth(on: root)
        addFHVBase(on: root)
        addFHVShadow(on: root)
        polishSoftTravelRugBarnMossCrestMaterials(on: root)
    }

    private static func addFHVBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFHVBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHVBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTravelRugBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHVStems(on root: SCNNode) {
        if root.childNode(withName: "htFHVStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHVStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTravelRugBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHVLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFHVLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHVLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTravelRugBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFHVBees(on root: SCNNode) {
        if root.childNode(withName: "htFHVBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHVBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTravelRugBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHVDew(on root: SCNNode) {
        if root.childNode(withName: "htFHVDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHVDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTravelRugBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFHVGrass(on root: SCNNode) {
        if root.childNode(withName: "htFHVGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHVGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTravelRugBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFHVButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFHVButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHVButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTravelRugBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFHVStone(on root: SCNNode) {
        if root.childNode(withName: "htFHVStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHVStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTravelRugBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFHVSoil(on root: SCNNode) {
        if root.childNode(withName: "htFHVSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHVSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTravelRugBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHVCloth(on root: SCNNode) {
        if root.childNode(withName: "htFHVCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHVCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTravelRugBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHVBase(on root: SCNNode) {
        if root.childNode(withName: "htFHVBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHVBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTravelRugBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFHVShadow(on root: SCNNode) {
        if root.childNode(withName: "htFHVShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFHVShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTravelRugBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTravelRugBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
