import SceneKit
import UIKit

/// Soft HT SoftBallingGunMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBallingGunMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCMTBlooms(on: root)
        addCMTStems(on: root)
        addCMTLeaves(on: root)
        addCMTBees(on: root)
        addCMTDew(on: root)
        addCMTGrass(on: root)
        addCMTButterfly(on: root)
        addCMTStone(on: root)
        addCMTSoil(on: root)
        addCMTCloth(on: root)
        addCMTBase(on: root)
        addCMTShadow(on: root)
        polishSoftBallingGunMossCrestMaterials(on: root)
    }

    private static func addCMTBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCMTBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMTBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softBallingGunMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMTStems(on root: SCNNode) {
        if root.childNode(withName: "htCMTStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMTStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softBallingGunMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMTLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCMTLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMTLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softBallingGunMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCMTBees(on root: SCNNode) {
        if root.childNode(withName: "htCMTBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMTBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softBallingGunMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMTDew(on root: SCNNode) {
        if root.childNode(withName: "htCMTDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMTDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softBallingGunMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCMTGrass(on root: SCNNode) {
        if root.childNode(withName: "htCMTGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMTGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softBallingGunMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCMTButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCMTButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMTButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softBallingGunMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCMTStone(on root: SCNNode) {
        if root.childNode(withName: "htCMTStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMTStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softBallingGunMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCMTSoil(on root: SCNNode) {
        if root.childNode(withName: "htCMTSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMTSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBallingGunMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMTCloth(on root: SCNNode) {
        if root.childNode(withName: "htCMTCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMTCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBallingGunMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMTBase(on root: SCNNode) {
        if root.childNode(withName: "htCMTBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMTBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBallingGunMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCMTShadow(on root: SCNNode) {
        if root.childNode(withName: "htCMTShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCMTShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softBallingGunMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBallingGunMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
