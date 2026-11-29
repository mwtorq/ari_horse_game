import SceneKit
import UIKit

/// Soft HT SoftBlanketVelcroMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBlanketVelcroMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addHQKBlooms(on: root)
        addHQKStems(on: root)
        addHQKLeaves(on: root)
        addHQKBees(on: root)
        addHQKDew(on: root)
        addHQKGrass(on: root)
        addHQKButterfly(on: root)
        addHQKStone(on: root)
        addHQKSoil(on: root)
        addHQKCloth(on: root)
        addHQKBase(on: root)
        addHQKShadow(on: root)
        polishSoftBlanketVelcroMossCrestMaterials(on: root)
    }

    private static func addHQKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htHQKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQKBlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBlanketVelcroMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQKStems(on root: SCNNode) {
        if root.childNode(withName: "htHQKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQKStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBlanketVelcroMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htHQKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQKLeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBlanketVelcroMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addHQKBees(on root: SCNNode) {
        if root.childNode(withName: "htHQKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQKBees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBlanketVelcroMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQKDew(on root: SCNNode) {
        if root.childNode(withName: "htHQKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQKDew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBlanketVelcroMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addHQKGrass(on root: SCNNode) {
        if root.childNode(withName: "htHQKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQKGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBlanketVelcroMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addHQKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htHQKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQKButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBlanketVelcroMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addHQKStone(on root: SCNNode) {
        if root.childNode(withName: "htHQKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQKStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBlanketVelcroMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addHQKSoil(on root: SCNNode) {
        if root.childNode(withName: "htHQKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQKSoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBlanketVelcroMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQKCloth(on root: SCNNode) {
        if root.childNode(withName: "htHQKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQKCloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBlanketVelcroMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQKBase(on root: SCNNode) {
        if root.childNode(withName: "htHQKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQKBase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBlanketVelcroMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addHQKShadow(on root: SCNNode) {
        if root.childNode(withName: "htHQKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htHQKShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softBlanketVelcroMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBlanketVelcroMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
