import SceneKit
import UIKit

/// Soft HT SoftThrushTreatMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftThrushTreatMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBTGBlooms(on: root)
        addBTGStems(on: root)
        addBTGLeaves(on: root)
        addBTGBees(on: root)
        addBTGDew(on: root)
        addBTGGrass(on: root)
        addBTGButterfly(on: root)
        addBTGStone(on: root)
        addBTGSoil(on: root)
        addBTGCloth(on: root)
        addBTGBase(on: root)
        addBTGShadow(on: root)
        polishSoftThrushTreatMossCrestMaterials(on: root)
    }

    private static func addBTGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBTGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTGBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softThrushTreatMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTGStems(on root: SCNNode) {
        if root.childNode(withName: "htBTGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTGStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softThrushTreatMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBTGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTGLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softThrushTreatMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBTGBees(on root: SCNNode) {
        if root.childNode(withName: "htBTGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTGBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softThrushTreatMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTGDew(on root: SCNNode) {
        if root.childNode(withName: "htBTGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTGDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softThrushTreatMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBTGGrass(on root: SCNNode) {
        if root.childNode(withName: "htBTGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTGGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softThrushTreatMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBTGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBTGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTGButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softThrushTreatMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBTGStone(on root: SCNNode) {
        if root.childNode(withName: "htBTGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTGStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softThrushTreatMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBTGSoil(on root: SCNNode) {
        if root.childNode(withName: "htBTGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTGSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThrushTreatMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTGCloth(on root: SCNNode) {
        if root.childNode(withName: "htBTGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTGCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThrushTreatMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTGBase(on root: SCNNode) {
        if root.childNode(withName: "htBTGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTGBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThrushTreatMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBTGShadow(on root: SCNNode) {
        if root.childNode(withName: "htBTGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBTGShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softThrushTreatMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftThrushTreatMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
