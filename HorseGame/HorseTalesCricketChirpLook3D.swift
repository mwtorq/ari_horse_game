import SceneKit
import UIKit

/// Soft HT CricketChirp accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesCricketChirpLook3D {

    static func applyAll(on root: SCNNode) {
        addCrcBlooms(on: root)
        addCrcStems(on: root)
        addCrcLeaves(on: root)
        addCrcBees(on: root)
        addCrcDew(on: root)
        addCrcGrass(on: root)
        addCrcButterfly(on: root)
        addCrcStone(on: root)
        addCrcSoil(on: root)
        addCrcCloth(on: root)
        addCrcBase(on: root)
        addCrcShadow(on: root)
        polishCricketChirpMaterials(on: root)
    }

    private static func addCrcBlooms(on root: SCNNode) {
        if root.childNode(withName: "htCrcBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrcBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.cricketChirpBloom(index: i)
            b.position = SCNVector3(p.x + 0.25 + Float(i % 4) * 0.12, 0.06, p.z + 0.45 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrcStems(on root: SCNNode) {
        if root.childNode(withName: "htCrcStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrcStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.cricketChirpStem(index: i)
            st.position = SCNVector3(p.x + 0.25 + Float(i % 4) * 0.12, 0.03, p.z + 0.45 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrcLeaves(on root: SCNNode) {
        if root.childNode(withName: "htCrcLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrcLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.cricketChirpLeaf(index: i)
            l.position = SCNVector3(p.x + 0.2 + Float(i) * 0.12, 0.09, p.z + 0.4)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCrcBees(on root: SCNNode) {
        if root.childNode(withName: "htCrcBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrcBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.cricketChirpBee(index: i)
            b.position = SCNVector3(p.x + 0.35 + Float(i) * 0.12, 0.14, p.z + 0.55)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrcDew(on root: SCNNode) {
        if root.childNode(withName: "htCrcDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrcDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.cricketChirpDew(index: i)
            d.position = SCNVector3(p.x + 0.3 + Float(i) * 0.08, 0.04, p.z + 0.5)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCrcGrass(on root: SCNNode) {
        if root.childNode(withName: "htCrcGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrcGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.cricketChirpGrass(index: i)
            g.position = SCNVector3(p.x + 0.15 + Float(i) * 0.1, 0.08, p.z + 0.35)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCrcButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCrcButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrcButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.cricketChirpButterfly(index: i)
            b.position = SCNVector3(p.x + 0.4 + Float(i) * 0.2, 0.2, p.z + 0.6)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCrcStone(on root: SCNNode) {
        if root.childNode(withName: "htCrcStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrcStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.cricketChirpStone(index: i)
            st.position = SCNVector3(p.x + 0.1 + Float(i) * 0.18, 0.05, p.z + 0.6)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCrcSoil(on root: SCNNode) {
        if root.childNode(withName: "htCrcSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrcSoil"
        let p = WorldCoords3D.place(.lawn)
        let so = GeometryKit3D.cricketChirpSoil()
        so.position = SCNVector3(p.x + 0.4, 0.03, p.z + 0.5)
        group.addChildNode(so)
        root.addChildNode(group)
    }
    private static func addCrcCloth(on root: SCNNode) {
        if root.childNode(withName: "htCrcCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrcCloth"
        let p = WorldCoords3D.place(.lawn)
        let c = GeometryKit3D.cricketChirpCloth()
        c.position = SCNVector3(p.x + 0.4, 0.04, p.z + 0.5)
        group.addChildNode(c)
        root.addChildNode(group)
    }
    private static func addCrcBase(on root: SCNNode) {
        if root.childNode(withName: "htCrcBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrcBase"
        let p = WorldCoords3D.place(.lawn)
        let b = GeometryKit3D.cricketChirpBase()
        b.position = SCNVector3(p.x + 0.4, 0.01, p.z + 0.5)
        group.addChildNode(b)
        root.addChildNode(group)
    }
    private static func addCrcShadow(on root: SCNNode) {
        if root.childNode(withName: "htCrcShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCrcShadow"
        let p = WorldCoords3D.place(.lawn)
        let sh = GeometryKit3D.cricketChirpShadow()
        sh.position = SCNVector3(p.x + 0.4, 0.005, p.z + 0.5)
        group.addChildNode(sh)
        root.addChildNode(group)
    }
    private static func polishCricketChirpMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
