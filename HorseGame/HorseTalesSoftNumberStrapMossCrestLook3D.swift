import SceneKit
import UIKit

/// Soft HT SoftNumberStrapMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNumberStrapMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIMKBlooms(on: root)
        addIMKStems(on: root)
        addIMKLeaves(on: root)
        addIMKBees(on: root)
        addIMKDew(on: root)
        addIMKGrass(on: root)
        addIMKButterfly(on: root)
        addIMKStone(on: root)
        addIMKSoil(on: root)
        addIMKCloth(on: root)
        addIMKBase(on: root)
        addIMKShadow(on: root)
        polishSoftNumberStrapMossCrestMaterials(on: root)
    }

    private static func addIMKBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIMKBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMKBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softNumberStrapMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMKStems(on root: SCNNode) {
        if root.childNode(withName: "htIMKStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMKStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softNumberStrapMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMKLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIMKLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMKLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softNumberStrapMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIMKBees(on root: SCNNode) {
        if root.childNode(withName: "htIMKBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMKBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softNumberStrapMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMKDew(on root: SCNNode) {
        if root.childNode(withName: "htIMKDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMKDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softNumberStrapMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIMKGrass(on root: SCNNode) {
        if root.childNode(withName: "htIMKGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMKGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softNumberStrapMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIMKButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIMKButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMKButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softNumberStrapMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIMKStone(on root: SCNNode) {
        if root.childNode(withName: "htIMKStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMKStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softNumberStrapMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIMKSoil(on root: SCNNode) {
        if root.childNode(withName: "htIMKSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMKSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNumberStrapMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMKCloth(on root: SCNNode) {
        if root.childNode(withName: "htIMKCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMKCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNumberStrapMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMKBase(on root: SCNNode) {
        if root.childNode(withName: "htIMKBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMKBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNumberStrapMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIMKShadow(on root: SCNNode) {
        if root.childNode(withName: "htIMKShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIMKShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNumberStrapMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNumberStrapMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
