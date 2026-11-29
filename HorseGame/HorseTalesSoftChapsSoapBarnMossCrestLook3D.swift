import SceneKit
import UIKit

/// Soft HT SoftChapsSoapBarnMossCrest accents — sibling post-build only; never owns RanchSCNWorld densify or #44 GameFlowViews.
enum HorseTalesSoftChapsSoapBarnMossCrestLook3D {

    static func applyAll(on root: SCNNode) {
        addIGQBlooms(on: root)
        addIGQStems(on: root)
        addIGQLeaves(on: root)
        addIGQBees(on: root)
        addIGQDew(on: root)
        addIGQGrass(on: root)
        addIGQButterfly(on: root)
        addIGQStone(on: root)
        addIGQSoil(on: root)
        addIGQCloth(on: root)
        addIGQBase(on: root)
        addIGQShadow(on: root)
        polishSoftChapsSoapBarnMossCrestMaterials(on: root)
    }

    private static func addIGQBlooms(on root: SCNNode) {
        if root.childNode(withName: "htIGQBlooms", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGQBlooms"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let b = GeometryKit3D.softChapsSoapBarnMossCrestBloom(index: i)
            b.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.38, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGQStems(on root: SCNNode) {
        if root.childNode(withName: "htIGQStems", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGQStems"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<8 {
            let st = GeometryKit3D.softChapsSoapBarnMossCrestStem(index: i)
            st.position = SCNVector3(p.x + -0.35 + Float(i % 4) * 0.12, 0.19, p.z + 0.62 + Float(i / 4) * 0.12)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGQLeaves(on root: SCNNode) {
        if root.childNode(withName: "htIGQLeaves", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGQLeaves"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let l = GeometryKit3D.softChapsSoapBarnMossCrestLeaf(index: i)
            l.position = SCNVector3(p.x + -0.4 + Float(i) * 0.12, 0.41, p.z + 0.57)
            group.addChildNode(l)
        }
        root.addChildNode(group)
    }
    private static func addIGQBees(on root: SCNNode) {
        if root.childNode(withName: "htIGQBees", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGQBees"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let b = GeometryKit3D.softChapsSoapBarnMossCrestBee(index: i)
            b.position = SCNVector3(p.x + -0.25 + Float(i) * 0.12, 0.48, p.z + 0.72)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGQDew(on root: SCNNode) {
        if root.childNode(withName: "htIGQDew", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGQDew"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<4 {
            let d = GeometryKit3D.softChapsSoapBarnMossCrestDew(index: i)
            d.position = SCNVector3(p.x + -0.3 + Float(i) * 0.08, 0.2, p.z + 0.67)
            group.addChildNode(d)
        }
        root.addChildNode(group)
    }
    private static func addIGQGrass(on root: SCNNode) {
        if root.childNode(withName: "htIGQGrass", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGQGrass"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<5 {
            let g = GeometryKit3D.softChapsSoapBarnMossCrestGrass(index: i)
            g.position = SCNVector3(p.x + -0.45 + Float(i) * 0.1, 0.4, p.z + 0.52)
            group.addChildNode(g)
        }
        root.addChildNode(group)
    }
    private static func addIGQButterfly(on root: SCNNode) {
        if root.childNode(withName: "htIGQButterfly", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGQButterfly"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<2 {
            let b = GeometryKit3D.softChapsSoapBarnMossCrestButterfly(index: i)
            b.position = SCNVector3(p.x + -0.2 + Float(i) * 0.2, 0.54, p.z + 0.77)
            group.addChildNode(b)
        }
        root.addChildNode(group)
    }
    private static func addIGQStone(on root: SCNNode) {
        if root.childNode(withName: "htIGQStone", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGQStone"
        let p = WorldCoords3D.place(.frankGarden)
        for i in 0..<3 {
            let st = GeometryKit3D.softChapsSoapBarnMossCrestStone(index: i)
            st.position = SCNVector3(p.x + -0.5 + Float(i) * 0.18, 0.05, p.z + 0.77)
            group.addChildNode(st)
        }
        root.addChildNode(group)
    }
    private static func addIGQSoil(on root: SCNNode) {
        if root.childNode(withName: "htIGQSoil", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGQSoil"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChapsSoapBarnMossCrestSoil()
        n.position = SCNVector3(p.x + -0.2, 0.03, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGQCloth(on root: SCNNode) {
        if root.childNode(withName: "htIGQCloth", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGQCloth"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChapsSoapBarnMossCrestCloth()
        n.position = SCNVector3(p.x + -0.2, 0.04, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGQBase(on root: SCNNode) {
        if root.childNode(withName: "htIGQBase", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGQBase"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChapsSoapBarnMossCrestBase()
        n.position = SCNVector3(p.x + -0.2, 0.01, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func addIGQShadow(on root: SCNNode) {
        if root.childNode(withName: "htIGQShadow", recursively: false) != nil { return }
        let group = SCNNode(); group.name = "htIGQShadow"
        let p = WorldCoords3D.place(.frankGarden)
        let n = GeometryKit3D.softChapsSoapBarnMossCrestShadow()
        n.position = SCNVector3(p.x + -0.2, 0.005, p.z + 0.67)
        group.addChildNode(n)
        root.addChildNode(group)
    }
    private static func polishSoftChapsSoapBarnMossCrestMaterials(on root: SCNNode) {
        root.enumerateChildNodes { node, _ in
            guard let name = node.name, name.hasPrefix("ht") else { return }
            node.geometry?.firstMaterial?.lightingModel = .physicallyBased
            node.geometry?.firstMaterial?.roughness.contents = 0.78
            node.geometry?.firstMaterial?.metalness.contents = 0.05
        }
    }
}
