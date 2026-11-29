import SceneKit
import UIKit

/// Soft HT SoftSpongeRackMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftSpongeRackMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBFFBlooms(on: root)
        addBFFStems(on: root)
        addBFFLeaves(on: root)
        addBFFBees(on: root)
        addBFFDew(on: root)
        addBFFGrass(on: root)
        addBFFButterfly(on: root)
        addBFFStone(on: root)
        addBFFSoil(on: root)
        addBFFCloth(on: root)
        addBFFBase(on: root)
        addBFFShadow(on: root)
        polishSoftSpongeRackMossCrestMaterials(on: root)
    }

    private static func addBFFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBFFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softSpongeRackMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFFStems(on root: SCNNode) {
        if root.childNode(withName: "htBFFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softSpongeRackMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBFFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softSpongeRackMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBFFBees(on root: SCNNode) {
        if root.childNode(withName: "htBFFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softSpongeRackMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFFDew(on root: SCNNode) {
        if root.childNode(withName: "htBFFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softSpongeRackMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBFFGrass(on root: SCNNode) {
        if root.childNode(withName: "htBFFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softSpongeRackMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBFFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBFFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softSpongeRackMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBFFStone(on root: SCNNode) {
        if root.childNode(withName: "htBFFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softSpongeRackMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBFFSoil(on root: SCNNode) {
        if root.childNode(withName: "htBFFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpongeRackMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFFCloth(on root: SCNNode) {
        if root.childNode(withName: "htBFFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpongeRackMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFFBase(on root: SCNNode) {
        if root.childNode(withName: "htBFFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpongeRackMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBFFShadow(on root: SCNNode) {
        if root.childNode(withName: "htBFFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBFFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softSpongeRackMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftSpongeRackMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
