import SceneKit
import UIKit

/// Soft HT SoftTrailerTieRingMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrailerTieRingMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFUGBlooms(on: root)
        addFUGStems(on: root)
        addFUGLeaves(on: root)
        addFUGBees(on: root)
        addFUGDew(on: root)
        addFUGGrass(on: root)
        addFUGButterfly(on: root)
        addFUGStone(on: root)
        addFUGSoil(on: root)
        addFUGCloth(on: root)
        addFUGBase(on: root)
        addFUGShadow(on: root)
        polishSoftTrailerTieRingMossCrestMaterials(on: root)
    }

    private static func addFUGBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFUGBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUGBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrailerTieRingMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUGStems(on root: SCNNode) {
        if root.childNode(withName: "htFUGStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUGStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrailerTieRingMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUGLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFUGLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUGLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrailerTieRingMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFUGBees(on root: SCNNode) {
        if root.childNode(withName: "htFUGBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUGBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrailerTieRingMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUGDew(on root: SCNNode) {
        if root.childNode(withName: "htFUGDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUGDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrailerTieRingMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFUGGrass(on root: SCNNode) {
        if root.childNode(withName: "htFUGGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUGGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrailerTieRingMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFUGButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFUGButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUGButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrailerTieRingMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFUGStone(on root: SCNNode) {
        if root.childNode(withName: "htFUGStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUGStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrailerTieRingMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFUGSoil(on root: SCNNode) {
        if root.childNode(withName: "htFUGSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUGSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrailerTieRingMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUGCloth(on root: SCNNode) {
        if root.childNode(withName: "htFUGCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUGCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrailerTieRingMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUGBase(on root: SCNNode) {
        if root.childNode(withName: "htFUGBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUGBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrailerTieRingMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFUGShadow(on root: SCNNode) {
        if root.childNode(withName: "htFUGShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFUGShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softTrailerTieRingMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrailerTieRingMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
