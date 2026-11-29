import SceneKit
import UIKit

/// Soft HT SoftBungeeCordCampMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBungeeCordCampMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFWKBlooms(on: root)
        addFWKStems(on: root)
        addFWKLeaves(on: root)
        addFWKBees(on: root)
        addFWKDew(on: root)
        addFWKGrass(on: root)
        addFWKButterfly(on: root)
        addFWKStone(on: root)
        addFWKSoil(on: root)
        addFWKCloth(on: root)
        addFWKBase(on: root)
        addFWKShadow(on: root)
        polishSoftBungeeCordCampMossCrestMaterials(on: root)
    }

    private static func addFWKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFWKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBungeeCordCampMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWKStems(on root: SCNNode) {
        if root.childNode(withName: "htFWKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBungeeCordCampMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFWKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBungeeCordCampMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFWKBees(on root: SCNNode) {
        if root.childNode(withName: "htFWKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBungeeCordCampMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWKDew(on root: SCNNode) {
        if root.childNode(withName: "htFWKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBungeeCordCampMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFWKGrass(on root: SCNNode) {
        if root.childNode(withName: "htFWKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBungeeCordCampMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFWKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFWKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBungeeCordCampMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFWKStone(on root: SCNNode) {
        if root.childNode(withName: "htFWKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBungeeCordCampMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFWKSoil(on root: SCNNode) {
        if root.childNode(withName: "htFWKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBungeeCordCampMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWKCloth(on root: SCNNode) {
        if root.childNode(withName: "htFWKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBungeeCordCampMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWKBase(on root: SCNNode) {
        if root.childNode(withName: "htFWKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBungeeCordCampMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFWKShadow(on root: SCNNode) {
        if root.childNode(withName: "htFWKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFWKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBungeeCordCampMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBungeeCordCampMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
