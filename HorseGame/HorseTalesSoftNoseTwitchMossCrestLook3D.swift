import SceneKit
import UIKit

/// Soft HT SoftNoseTwitchMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftNoseTwitchMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addCNABlooms(on: root)
        addCNAStems(on: root)
        addCNALeaves(on: root)
        addCNABees(on: root)
        addCNADew(on: root)
        addCNAGrass(on: root)
        addCNAButterfly(on: root)
        addCNAStone(on: root)
        addCNASoil(on: root)
        addCNACloth(on: root)
        addCNABase(on: root)
        addCNAShadow(on: root)
        polishSoftNoseTwitchMossCrestMaterials(on: root)
    }

    private static func addCNABlooms(on root: SCNNode) {
        if root.childNode(withName: "htCNABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softNoseTwitchMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNAStems(on root: SCNNode) {
        if root.childNode(withName: "htCNAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softNoseTwitchMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNALeaves(on root: SCNNode) {
        if root.childNode(withName: "htCNALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softNoseTwitchMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addCNABees(on root: SCNNode) {
        if root.childNode(withName: "htCNABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softNoseTwitchMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNADew(on root: SCNNode) {
        if root.childNode(withName: "htCNADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softNoseTwitchMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addCNAGrass(on root: SCNNode) {
        if root.childNode(withName: "htCNAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softNoseTwitchMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addCNAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htCNAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softNoseTwitchMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addCNAStone(on root: SCNNode) {
        if root.childNode(withName: "htCNAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softNoseTwitchMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addCNASoil(on root: SCNNode) {
        if root.childNode(withName: "htCNASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNoseTwitchMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNACloth(on root: SCNNode) {
        if root.childNode(withName: "htCNACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNoseTwitchMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNABase(on root: SCNNode) {
        if root.childNode(withName: "htCNABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNoseTwitchMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addCNAShadow(on root: SCNNode) {
        if root.childNode(withName: "htCNAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htCNAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softNoseTwitchMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftNoseTwitchMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
