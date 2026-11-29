import SceneKit
import UIKit

/// Soft HT SoftWreathLabelMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftWreathLabelMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addJFFBlooms(on: root)
        addJFFStems(on: root)
        addJFFLeaves(on: root)
        addJFFBees(on: root)
        addJFFDew(on: root)
        addJFFGrass(on: root)
        addJFFButterfly(on: root)
        addJFFStone(on: root)
        addJFFSoil(on: root)
        addJFFCloth(on: root)
        addJFFBase(on: root)
        addJFFShadow(on: root)
        polishSoftWreathLabelMossCrestMaterials(on: root)
    }

    private static func addJFFBlooms(on root: SCNNode) {
        if root.childNode(withName: "htJFFBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFFBlooms"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let b = GeometryKit3D.softWreathLabelMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFFStems(on root: SCNNode) {
        if root.childNode(withName: "htJFFStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFFStems"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<8 {
            let st = GeometryKit3D.softWreathLabelMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFFLeaves(on root: SCNNode) {
        if root.childNode(withName: "htJFFLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFFLeaves"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let l = GeometryKit3D.softWreathLabelMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addJFFBees(on root: SCNNode) {
        if root.childNode(withName: "htJFFBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFFBees"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let b = GeometryKit3D.softWreathLabelMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFFDew(on root: SCNNode) {
        if root.childNode(withName: "htJFFDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFFDew"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<4 {
            let d = GeometryKit3D.softWreathLabelMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addJFFGrass(on root: SCNNode) {
        if root.childNode(withName: "htJFFGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFFGrass"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<5 {
            let g = GeometryKit3D.softWreathLabelMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addJFFButterfly(on root: SCNNode) {
        if root.childNode(withName: "htJFFButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFFButterfly"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<2 {
            let b = GeometryKit3D.softWreathLabelMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addJFFStone(on root: SCNNode) {
        if root.childNode(withName: "htJFFStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFFStone"
        let p = WorldCoords3D.place(.lawn)
        for i in 0..<3 {
            let st = GeometryKit3D.softWreathLabelMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addJFFSoil(on root: SCNNode) {
        if root.childNode(withName: "htJFFSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFFSoil"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWreathLabelMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFFCloth(on root: SCNNode) {
        if root.childNode(withName: "htJFFCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFFCloth"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWreathLabelMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFFBase(on root: SCNNode) {
        if root.childNode(withName: "htJFFBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFFBase"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWreathLabelMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addJFFShadow(on root: SCNNode) {
        if root.childNode(withName: "htJFFShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htJFFShadow"
        let p = WorldCoords3D.place(.lawn)
        let n = GeometryKit3D.softWreathLabelMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftWreathLabelMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
