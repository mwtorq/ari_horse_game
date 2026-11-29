import SceneKit
import UIKit

/// Soft HT SoftBadgeCaseBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftBadgeCaseBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJNABlooms(on: root)
        addJNAStems(on: root)
        addJNALeaves(on: root)
        addJNABees(on: root)
        addJNADew(on: root)
        addJNAGrass(on: root)
        addJNAButterfly(on: root)
        addJNAStone(on: root)
        addJNASoil(on: root)
        addJNACloth(on: root)
        addJNABase(on: root)
        addJNAShadow(on: root)
        polishSoftBadgeCaseBarnMossCrestMaterials(on: root)
    }

    private static func addJNABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJNABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softBadgeCaseBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNAStems(on root: SCNNode) {
        if root.childNode(withName: "htJNAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softBadgeCaseBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJNALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softBadgeCaseBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJNABees(on root: SCNNode) {
        if root.childNode(withName: "htJNABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softBadgeCaseBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNADew(on root: SCNNode) {
        if root.childNode(withName: "htJNADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softBadgeCaseBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJNAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJNAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softBadgeCaseBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJNAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJNAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softBadgeCaseBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJNAStone(on root: SCNNode) {
        if root.childNode(withName: "htJNAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softBadgeCaseBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJNASoil(on root: SCNNode) {
        if root.childNode(withName: "htJNASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBadgeCaseBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNACloth(on root: SCNNode) {
        if root.childNode(withName: "htJNACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBadgeCaseBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNABase(on root: SCNNode) {
        if root.childNode(withName: "htJNABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBadgeCaseBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJNAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJNAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJNAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softBadgeCaseBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftBadgeCaseBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
