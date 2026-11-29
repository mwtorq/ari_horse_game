import SceneKit
import UIKit

/// Soft HT SoftTailGuardShowMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftTailGuardShowMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFTTBlooms(on: root)
        addFTTStems(on: root)
        addFTTLeaves(on: root)
        addFTTBees(on: root)
        addFTTDew(on: root)
        addFTTGrass(on: root)
        addFTTButterfly(on: root)
        addFTTStone(on: root)
        addFTTSoil(on: root)
        addFTTCloth(on: root)
        addFTTBase(on: root)
        addFTTShadow(on: root)
        polishSoftTailGuardShowMossCrestMaterials(on: root)
    }

    private static func addFTTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFTTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softTailGuardShowMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTTStems(on root: SCNNode) {
        if root.childNode(withName: "htFTTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softTailGuardShowMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFTTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softTailGuardShowMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFTTBees(on root: SCNNode) {
        if root.childNode(withName: "htFTTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softTailGuardShowMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTTDew(on root: SCNNode) {
        if root.childNode(withName: "htFTTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softTailGuardShowMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFTTGrass(on root: SCNNode) {
        if root.childNode(withName: "htFTTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softTailGuardShowMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFTTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFTTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softTailGuardShowMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFTTStone(on root: SCNNode) {
        if root.childNode(withName: "htFTTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softTailGuardShowMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFTTSoil(on root: SCNNode) {
        if root.childNode(withName: "htFTTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTailGuardShowMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTTCloth(on root: SCNNode) {
        if root.childNode(withName: "htFTTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTailGuardShowMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTTBase(on root: SCNNode) {
        if root.childNode(withName: "htFTTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTailGuardShowMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFTTShadow(on root: SCNNode) {
        if root.childNode(withName: "htFTTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFTTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softTailGuardShowMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftTailGuardShowMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
