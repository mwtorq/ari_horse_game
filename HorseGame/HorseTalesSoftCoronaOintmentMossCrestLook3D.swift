import SceneKit
import UIKit

/// Soft HT SoftCoronaOintmentMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftCoronaOintmentMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFDKBlooms(on: root)
        addFDKStems(on: root)
        addFDKLeaves(on: root)
        addFDKBees(on: root)
        addFDKDew(on: root)
        addFDKGrass(on: root)
        addFDKButterfly(on: root)
        addFDKStone(on: root)
        addFDKSoil(on: root)
        addFDKCloth(on: root)
        addFDKBase(on: root)
        addFDKShadow(on: root)
        polishSoftCoronaOintmentMossCrestMaterials(on: root)
    }

    private static func addFDKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFDKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softCoronaOintmentMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDKStems(on root: SCNNode) {
        if root.childNode(withName: "htFDKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softCoronaOintmentMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFDKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softCoronaOintmentMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFDKBees(on root: SCNNode) {
        if root.childNode(withName: "htFDKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softCoronaOintmentMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDKDew(on root: SCNNode) {
        if root.childNode(withName: "htFDKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softCoronaOintmentMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFDKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFDKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softCoronaOintmentMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFDKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFDKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softCoronaOintmentMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFDKStone(on root: SCNNode) {
        if root.childNode(withName: "htFDKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softCoronaOintmentMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFDKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFDKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoronaOintmentMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFDKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoronaOintmentMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDKBase(on root: SCNNode) {
        if root.childNode(withName: "htFDKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoronaOintmentMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFDKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFDKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFDKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softCoronaOintmentMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftCoronaOintmentMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
