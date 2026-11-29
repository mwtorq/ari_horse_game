import SceneKit
import UIKit

/// Soft HT SoftTrophyRackBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTrophyRackBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIPABlooms(on: root)
        addIPAStems(on: root)
        addIPALeaves(on: root)
        addIPABees(on: root)
        addIPADew(on: root)
        addIPAGrass(on: root)
        addIPAButterfly(on: root)
        addIPAStone(on: root)
        addIPASoil(on: root)
        addIPACloth(on: root)
        addIPABase(on: root)
        addIPAShadow(on: root)
        polishSoftTrophyRackBarnMossCrestMaterials(on: root)
    }

    private static func addIPABlooms(on root: SCNNode) {
        if root.childNode(withName: "htIPABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPABlooms"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTrophyRackBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPAStems(on root: SCNNode) {
        if root.childNode(withName: "htIPAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPAStems"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTrophyRackBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPALeaves(on root: SCNNode) {
        if root.childNode(withName: "htIPALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPALeaves"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTrophyRackBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIPABees(on root: SCNNode) {
        if root.childNode(withName: "htIPABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPABees"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTrophyRackBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPADew(on root: SCNNode) {
        if root.childNode(withName: "htIPADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPADew"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTrophyRackBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIPAGrass(on root: SCNNode) {
        if root.childNode(withName: "htIPAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPAGrass"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTrophyRackBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIPAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIPAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPAButterfly"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTrophyRackBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIPAStone(on root: SCNNode) {
        if root.childNode(withName: "htIPAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPAStone"
        let p = WorldCoords3D.place(.barn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTrophyRackBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIPASoil(on root: SCNNode) {
        if root.childNode(withName: "htIPASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPASoil"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrophyRackBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPACloth(on root: SCNNode) {
        if root.childNode(withName: "htIPACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPACloth"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrophyRackBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPABase(on root: SCNNode) {
        if root.childNode(withName: "htIPABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPABase"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrophyRackBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIPAShadow(on root: SCNNode) {
        if root.childNode(withName: "htIPAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIPAShadow"
        let p = WorldCoords3D.place(.barn)
        let n = GeometryKit3D.softTrophyRackBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTrophyRackBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
