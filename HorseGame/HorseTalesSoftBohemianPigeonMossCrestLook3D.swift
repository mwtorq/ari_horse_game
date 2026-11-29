import SceneKit
import UIKit

/// Soft HT SoftBohemianPigeonMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBohemianPigeonMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addBPTBlooms(on: root)
        addBPTStems(on: root)
        addBPTLeaves(on: root)
        addBPTBees(on: root)
        addBPTDew(on: root)
        addBPTGrass(on: root)
        addBPTButterfly(on: root)
        addBPTStone(on: root)
        addBPTSoil(on: root)
        addBPTCloth(on: root)
        addBPTBase(on: root)
        addBPTShadow(on: root)
        polishSoftBohemianPigeonMossCrestMaterials(on: root)
    }

    private static func addBPTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htBPTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPTBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBohemianPigeonMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPTStems(on root: SCNNode) {
        if root.childNode(withName: "htBPTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPTStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBohemianPigeonMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htBPTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPTLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBohemianPigeonMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addBPTBees(on root: SCNNode) {
        if root.childNode(withName: "htBPTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPTBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBohemianPigeonMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPTDew(on root: SCNNode) {
        if root.childNode(withName: "htBPTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPTDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBohemianPigeonMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addBPTGrass(on root: SCNNode) {
        if root.childNode(withName: "htBPTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPTGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBohemianPigeonMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addBPTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htBPTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPTButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBohemianPigeonMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addBPTStone(on root: SCNNode) {
        if root.childNode(withName: "htBPTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPTStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBohemianPigeonMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addBPTSoil(on root: SCNNode) {
        if root.childNode(withName: "htBPTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPTSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBohemianPigeonMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPTCloth(on root: SCNNode) {
        if root.childNode(withName: "htBPTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPTCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBohemianPigeonMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPTBase(on root: SCNNode) {
        if root.childNode(withName: "htBPTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPTBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBohemianPigeonMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addBPTShadow(on root: SCNNode) {
        if root.childNode(withName: "htBPTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htBPTShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBohemianPigeonMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBohemianPigeonMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
