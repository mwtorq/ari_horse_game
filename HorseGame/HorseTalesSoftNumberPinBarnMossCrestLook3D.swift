import SceneKit
import UIKit

/// Soft HT SoftNumberPinBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberPinBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFMKBlooms(on: root)
        addFMKStems(on: root)
        addFMKLeaves(on: root)
        addFMKBees(on: root)
        addFMKDew(on: root)
        addFMKGrass(on: root)
        addFMKButterfly(on: root)
        addFMKStone(on: root)
        addFMKSoil(on: root)
        addFMKCloth(on: root)
        addFMKBase(on: root)
        addFMKShadow(on: root)
        polishSoftNumberPinBarnMossCrestMaterials(on: root)
    }

    private static func addFMKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFMKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberPinBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMKStems(on root: SCNNode) {
        if root.childNode(withName: "htFMKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberPinBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFMKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberPinBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFMKBees(on root: SCNNode) {
        if root.childNode(withName: "htFMKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberPinBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMKDew(on root: SCNNode) {
        if root.childNode(withName: "htFMKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberPinBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFMKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFMKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberPinBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFMKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFMKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberPinBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFMKStone(on root: SCNNode) {
        if root.childNode(withName: "htFMKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberPinBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFMKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFMKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNumberPinBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFMKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNumberPinBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMKBase(on root: SCNNode) {
        if root.childNode(withName: "htFMKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNumberPinBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFMKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFMKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFMKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNumberPinBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberPinBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
