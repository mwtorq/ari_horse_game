import SceneKit
import UIKit

/// Soft HT SoftEmblemTagBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftEmblemTagBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJUABlooms(on: root)
        addJUAStems(on: root)
        addJUALeaves(on: root)
        addJUABees(on: root)
        addJUADew(on: root)
        addJUAGrass(on: root)
        addJUAButterfly(on: root)
        addJUAStone(on: root)
        addJUASoil(on: root)
        addJUACloth(on: root)
        addJUABase(on: root)
        addJUAShadow(on: root)
        polishSoftEmblemTagBarnMossCrestMaterials(on: root)
    }

    private static func addJUABlooms(on root: SCNNode) {
        if root.childNode(withName: "htJUABlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUABlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softEmblemTagBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUAStems(on root: SCNNode) {
        if root.childNode(withName: "htJUAStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUAStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softEmblemTagBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUALeaves(on root: SCNNode) {
        if root.childNode(withName: "htJUALeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUALeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softEmblemTagBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJUABees(on root: SCNNode) {
        if root.childNode(withName: "htJUABees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUABees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softEmblemTagBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUADew(on root: SCNNode) {
        if root.childNode(withName: "htJUADew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUADew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softEmblemTagBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJUAGrass(on root: SCNNode) {
        if root.childNode(withName: "htJUAGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUAGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softEmblemTagBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJUAButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJUAButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUAButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softEmblemTagBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJUAStone(on root: SCNNode) {
        if root.childNode(withName: "htJUAStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUAStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softEmblemTagBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJUASoil(on root: SCNNode) {
        if root.childNode(withName: "htJUASoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUASoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmblemTagBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUACloth(on root: SCNNode) {
        if root.childNode(withName: "htJUACloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUACloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmblemTagBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUABase(on root: SCNNode) {
        if root.childNode(withName: "htJUABase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUABase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmblemTagBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJUAShadow(on root: SCNNode) {
        if root.childNode(withName: "htJUAShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJUAShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softEmblemTagBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftEmblemTagBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
