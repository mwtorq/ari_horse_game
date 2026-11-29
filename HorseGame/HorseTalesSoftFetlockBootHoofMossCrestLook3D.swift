import SceneKit
import UIKit

/// Soft HT SoftFetlockBootHoofMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftFetlockBootHoofMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addFBTBlooms(on: root)
        addFBTStems(on: root)
        addFBTLeaves(on: root)
        addFBTBees(on: root)
        addFBTDew(on: root)
        addFBTGrass(on: root)
        addFBTButterfly(on: root)
        addFBTStone(on: root)
        addFBTSoil(on: root)
        addFBTCloth(on: root)
        addFBTBase(on: root)
        addFBTShadow(on: root)
        polishSoftFetlockBootHoofMossCrestMaterials(on: root)
    }

    private static func addFBTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htFBTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softFetlockBootHoofMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBTStems(on root: SCNNode) {
        if root.childNode(withName: "htFBTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softFetlockBootHoofMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htFBTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softFetlockBootHoofMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addFBTBees(on root: SCNNode) {
        if root.childNode(withName: "htFBTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softFetlockBootHoofMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBTDew(on root: SCNNode) {
        if root.childNode(withName: "htFBTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softFetlockBootHoofMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addFBTGrass(on root: SCNNode) {
        if root.childNode(withName: "htFBTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softFetlockBootHoofMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addFBTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htFBTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softFetlockBootHoofMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addFBTStone(on root: SCNNode) {
        if root.childNode(withName: "htFBTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softFetlockBootHoofMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addFBTSoil(on root: SCNNode) {
        if root.childNode(withName: "htFBTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFetlockBootHoofMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBTCloth(on root: SCNNode) {
        if root.childNode(withName: "htFBTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFetlockBootHoofMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBTBase(on root: SCNNode) {
        if root.childNode(withName: "htFBTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFetlockBootHoofMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addFBTShadow(on root: SCNNode) {
        if root.childNode(withName: "htFBTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htFBTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softFetlockBootHoofMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftFetlockBootHoofMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
